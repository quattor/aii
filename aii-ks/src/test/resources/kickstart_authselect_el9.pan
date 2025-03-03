@{
Profile to ensure that a configured authselect profile is used on EL9
@}
object template kickstart_authselect_el9;

include 'kickstart';

prefix "/system/aii/osinstall/ks";
"version" = "34.25";
"authselect_profile" = "sssd";
