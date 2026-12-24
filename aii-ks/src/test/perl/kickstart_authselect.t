use strict;
use warnings;
use Test::More;
use Test::Quattor qw(kickstart_authselect_el8 kickstart_authselect_el9);
use NCM::Component::ks;
use CAF::FileWriter;
use CAF::Object;

=pod

=head1 SYNOPSIS

Tests for the C<kscommands> method with emphasis on the authentication
configuration: the deprecated C<auth> command is used before EL8, C<authselect>
from EL8 onwards.

=cut

$CAF::Object::NoAction = 1;

my $fh = CAF::FileWriter->new("target/test/ks");
# This module simply prints to the default filehandle.
select($fh);

my $ks = NCM::Component::ks->new('ks');
my $cfg = get_config_for_profile('kickstart_authselect_el8');

NCM::Component::ks::kscommands($cfg);

like($fh, qr{^authselect\sselect\sminimal\s--force}m, 'default authselect profile on EL8');
unlike($fh, qr{^auth\s}m, 'deprecated auth command not used on EL8');

# close the selected FH and reset STDOUT
NCM::Component::ks::ksclose;

$fh = CAF::FileWriter->new("target/test/ks");
select($fh);

$cfg = get_config_for_profile('kickstart_authselect_el9');
NCM::Component::ks::kscommands($cfg);

like($fh, qr{^authselect\sselect\ssssd\s--force}m, 'configured authselect profile on EL9');
unlike($fh, qr{^auth\s}m, 'deprecated auth command not used on EL9');

# close the selected FH and reset STDOUT
NCM::Component::ks::ksclose;

done_testing();
