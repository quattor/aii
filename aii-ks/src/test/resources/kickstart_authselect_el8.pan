@{
Profile to ensure that authselect is used on EL8 with the default profile
@}
object template kickstart_authselect_el8;

include 'kickstart';

prefix "/system/aii/osinstall/ks";
"version" = "33.16";
