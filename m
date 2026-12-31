From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pentest-toolkit-*: init at 1.0.0
Date: Thu, 31 Dec 2026 00:17:20 +0000
Message-ID: <609630.patch.f053f08fce15@nixpkgs.nixlore.dev>
In-Reply-To: <609630@nixpkgs.nixlore.dev>
References: <609630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609630/commits/f053f08fce158824fa5dabfc2f0654a427daeb70
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BegdeBekir/PentestToolkit

Tools for internal network, Active Directory, Wi-Fi, BLE,
external recon and web application security assessments
---
 pkgs/by-name/ac/aclaudit/package.nix          |   2 +
 pkgs/by-name/ad/adcsaudit/package.nix         |   2 +
 pkgs/by-name/ad/adidnsaudit/package.nix       |   2 +
 pkgs/by-name/ad/adposture/package.nix         |   2 +
 pkgs/by-name/ap/apiauthz/package.nix          |   2 +
 pkgs/by-name/as/assetdiscovery/package.nix    |   2 +
 pkgs/by-name/ba/backupexposure/package.nix    |   2 +
 pkgs/by-name/bl/bleaudit/package.nix          |   2 +
 pkgs/by-name/ca/cameraaudit/package.nix       |   2 +
 pkgs/by-name/cl/cleartextaudit/package.nix    |   2 +
 pkgs/by-name/cl/cleartextsniff/package.nix    |   2 +
 pkgs/by-name/cl/clientprobeaudit/package.nix  |   2 +
 pkgs/by-name/cl/cloudbuckethunt/package.nix   |   2 +
 pkgs/by-name/co/codeleakhunt/package.nix      |   2 +
 pkgs/by-name/co/coercionsurface/package.nix   |   2 +
 pkgs/by-name/co/configaudit/package.nix       |   2 +
 pkgs/by-name/co/contenthunter/package.nix     |   2 +
 pkgs/by-name/db/dbexposure/package.nix        |   2 +
 pkgs/by-name/dc/dcvulncheck/package.nix       |   2 +
 pkgs/by-name/de/defaultlogin/package.nix      |   2 +
 pkgs/by-name/de/delegationaudit/package.nix   |   2 +
 pkgs/by-name/de/devopsexposure/package.nix    |   2 +
 pkgs/by-name/dh/dhcpaudit/package.nix         |   2 +
 pkgs/by-name/dn/dnsaudit/package.nix          |   2 +
 .../en/enterprisewifiaudit/package.nix        |   2 +
 pkgs/by-name/ex/exchangeaudit/package.nix     |   2 +
 pkgs/by-name/fi/findingscorrelate/package.nix |   2 +
 pkgs/by-name/ft/ftpaudit/package.nix          |   2 +
 pkgs/by-name/gp/gpphunter/package.nix         |   2 +
 pkgs/by-name/gu/guestnetaudit/package.nix     |   2 +
 pkgs/by-name/ho/hostconfigaudit/package.nix   |   2 +
 pkgs/by-name/ho/hostsweep/package.nix         |   2 +
 .../hy/hybrididentityaudit/package.nix        |   2 +
 pkgs/by-name/ic/icsaudit/package.nix          |   2 +
 pkgs/by-name/in/infraaudit/package.nix        |   2 +
 pkgs/by-name/ip/ipmiaudit/package.nix         |   2 +
 pkgs/by-name/ip/ipv6audit/package.nix         |   2 +
 pkgs/by-name/ke/kerberosaudit/package.nix     |   2 +
 pkgs/by-name/l2/l2audit/package.nix           |   2 +
 pkgs/by-name/la/lapsaudit/package.nix         |   2 +
 pkgs/by-name/ld/ldapaudit/package.nix         |   2 +
 pkgs/by-name/le/legacywindows/package.nix     |   2 +
 pkgs/by-name/li/linuxaudit/package.nix        |   2 +
 pkgs/by-name/ma/maqcheck/package.nix          |   2 +
 .../by-name/mi/middlewareexposure/package.nix |   2 +
 pkgs/by-name/na/nacaudit/package.nix          |   2 +
 pkgs/by-name/na/nameresaudit/package.nix      |   2 +
 pkgs/by-name/nf/nfsaudit/package.nix          |   2 +
 pkgs/by-name/nt/ntpaudit/package.nix          |   2 +
 pkgs/by-name/pa/panelhunter/package.nix       |   2 +
 pkgs/by-name/pe/pentestrunner/package.nix     |   2 +
 pkgs/by-name/po/portprobe/package.nix         |   2 +
 pkgs/by-name/pr/pre2kaudit/package.nix        |   2 +
 pkgs/by-name/pr/printeraudit/package.nix      |   2 +
 pkgs/by-name/rd/rdpaudit/package.nix          |   2 +
 pkgs/by-name/re/relaysurface/package.nix      |   2 +
 pkgs/by-name/re/remoteaccessaudit/package.nix |   2 +
 pkgs/by-name/ro/rogueapdetect/package.nix     |   2 +
 pkgs/by-name/rp/rpcmap/package.nix            |   2 +
 pkgs/by-name/sc/sccmaudit/package.nix         |   2 +
 pkgs/by-name/se/segmentcheck/package.nix      |   2 +
 pkgs/by-name/sh/sharesecrets/package.nix      |   2 +
 pkgs/by-name/sm/smbaudit/package.nix          |   2 +
 pkgs/by-name/sm/smbvulncheck/package.nix      |   2 +
 pkgs/by-name/sm/smtpaudit/package.nix         |   2 +
 pkgs/by-name/sn/snmpaudit/package.nix         |   2 +
 pkgs/by-name/ss/sshaudit/package.nix          |   2 +
 pkgs/by-name/st/storageaudit/package.nix      |   2 +
 pkgs/by-name/su/subdomainhunt/package.nix     |   2 +
 pkgs/by-name/ta/takeovercheck/package.nix     |   2 +
 pkgs/by-name/tl/tlsaudit/package.nix          |   2 +
 pkgs/by-name/tr/trustaudit/package.nix        |   2 +
 pkgs/by-name/ur/urlharvest/package.nix        |   2 +
 pkgs/by-name/us/userenum/package.nix          |   2 +
 pkgs/by-name/ve/versionhunter/package.nix     |   2 +
 pkgs/by-name/vi/virtaudit/package.nix         |   2 +
 pkgs/by-name/vo/voipaudit/package.nix         |   2 +
 pkgs/by-name/we/webinventory/package.nix      |   2 +
 pkgs/by-name/we/webposture/package.nix        |   2 +
 pkgs/by-name/wi/wifiattackdetect/package.nix  |   2 +
 pkgs/by-name/wi/wifibaseline/package.nix      |   2 +
 pkgs/by-name/wi/wificrypto/package.nix        |   2 +
 pkgs/by-name/wi/wifimap/package.nix           |   2 +
 pkgs/by-name/wi/wifipolicy/package.nix        |   2 +
 pkgs/by-name/wi/wifisurvey/package.nix        |   2 +
 pkgs/by-name/wi/wifitimeline/package.nix      |   2 +
 pkgs/by-name/wi/winrmaudit/package.nix        |   2 +
 pkgs/by-name/wl/wlanprofileaudit/package.nix  |   2 +
 pkgs/by-name/wp/wpadcheck/package.nix         |   2 +
 pkgs/by-name/wp/wpsaudit/package.nix          |   2 +
 pkgs/by-name/ws/wsusaudit/package.nix         |   2 +
 pkgs/by-name/ze/zerologoncheck/package.nix    |   2 +
 .../pentest-toolkit/default.nix               | 323 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  95 ++++++
 94 files changed, 602 insertions(+)
 create mode 100644 pkgs/by-name/ac/aclaudit/package.nix
 create mode 100644 pkgs/by-name/ad/adcsaudit/package.nix
 create mode 100644 pkgs/by-name/ad/adidnsaudit/package.nix
 create mode 100644 pkgs/by-name/ad/adposture/package.nix
 create mode 100644 pkgs/by-name/ap/apiauthz/package.nix
 create mode 100644 pkgs/by-name/as/assetdiscovery/package.nix
 create mode 100644 pkgs/by-name/ba/backupexposure/package.nix
 create mode 100644 pkgs/by-name/bl/bleaudit/package.nix
 create mode 100644 pkgs/by-name/ca/cameraaudit/package.nix
 create mode 100644 pkgs/by-name/cl/cleartextaudit/package.nix
 create mode 100644 pkgs/by-name/cl/cleartextsniff/package.nix
 create mode 100644 pkgs/by-name/cl/clientprobeaudit/package.nix
 create mode 100644 pkgs/by-name/cl/cloudbuckethunt/package.nix
 create mode 100644 pkgs/by-name/co/codeleakhunt/package.nix
 create mode 100644 pkgs/by-name/co/coercionsurface/package.nix
 create mode 100644 pkgs/by-name/co/configaudit/package.nix
 create mode 100644 pkgs/by-name/co/contenthunter/package.nix
 create mode 100644 pkgs/by-name/db/dbexposure/package.nix
 create mode 100644 pkgs/by-name/dc/dcvulncheck/package.nix
 create mode 100644 pkgs/by-name/de/defaultlogin/package.nix
 create mode 100644 pkgs/by-name/de/delegationaudit/package.nix
 create mode 100644 pkgs/by-name/de/devopsexposure/package.nix
 create mode 100644 pkgs/by-name/dh/dhcpaudit/package.nix
 create mode 100644 pkgs/by-name/dn/dnsaudit/package.nix
 create mode 100644 pkgs/by-name/en/enterprisewifiaudit/package.nix
 create mode 100644 pkgs/by-name/ex/exchangeaudit/package.nix
 create mode 100644 pkgs/by-name/fi/findingscorrelate/package.nix
 create mode 100644 pkgs/by-name/ft/ftpaudit/package.nix
 create mode 100644 pkgs/by-name/gp/gpphunter/package.nix
 create mode 100644 pkgs/by-name/gu/guestnetaudit/package.nix
 create mode 100644 pkgs/by-name/ho/hostconfigaudit/package.nix
 create mode 100644 pkgs/by-name/ho/hostsweep/package.nix
 create mode 100644 pkgs/by-name/hy/hybrididentityaudit/package.nix
 create mode 100644 pkgs/by-name/ic/icsaudit/package.nix
 create mode 100644 pkgs/by-name/in/infraaudit/package.nix
 create mode 100644 pkgs/by-name/ip/ipmiaudit/package.nix
 create mode 100644 pkgs/by-name/ip/ipv6audit/package.nix
 create mode 100644 pkgs/by-name/ke/kerberosaudit/package.nix
 create mode 100644 pkgs/by-name/l2/l2audit/package.nix
 create mode 100644 pkgs/by-name/la/lapsaudit/package.nix
 create mode 100644 pkgs/by-name/ld/ldapaudit/package.nix
 create mode 100644 pkgs/by-name/le/legacywindows/package.nix
 create mode 100644 pkgs/by-name/li/linuxaudit/package.nix
 create mode 100644 pkgs/by-name/ma/maqcheck/package.nix
 create mode 100644 pkgs/by-name/mi/middlewareexposure/package.nix
 create mode 100644 pkgs/by-name/na/nacaudit/package.nix
 create mode 100644 pkgs/by-name/na/nameresaudit/package.nix
 create mode 100644 pkgs/by-name/nf/nfsaudit/package.nix
 create mode 100644 pkgs/by-name/nt/ntpaudit/package.nix
 create mode 100644 pkgs/by-name/pa/panelhunter/package.nix
 create mode 100644 pkgs/by-name/pe/pentestrunner/package.nix
 create mode 100644 pkgs/by-name/po/portprobe/package.nix
 create mode 100644 pkgs/by-name/pr/pre2kaudit/package.nix
 create mode 100644 pkgs/by-name/pr/printeraudit/package.nix
 create mode 100644 pkgs/by-name/rd/rdpaudit/package.nix
 create mode 100644 pkgs/by-name/re/relaysurface/package.nix
 create mode 100644 pkgs/by-name/re/remoteaccessaudit/package.nix
 create mode 100644 pkgs/by-name/ro/rogueapdetect/package.nix
 create mode 100644 pkgs/by-name/rp/rpcmap/package.nix
 create mode 100644 pkgs/by-name/sc/sccmaudit/package.nix
 create mode 100644 pkgs/by-name/se/segmentcheck/package.nix
 create mode 100644 pkgs/by-name/sh/sharesecrets/package.nix
 create mode 100644 pkgs/by-name/sm/smbaudit/package.nix
 create mode 100644 pkgs/by-name/sm/smbvulncheck/package.nix
 create mode 100644 pkgs/by-name/sm/smtpaudit/package.nix
 create mode 100644 pkgs/by-name/sn/snmpaudit/package.nix
 create mode 100644 pkgs/by-name/ss/sshaudit/package.nix
 create mode 100644 pkgs/by-name/st/storageaudit/package.nix
 create mode 100644 pkgs/by-name/su/subdomainhunt/package.nix
 create mode 100644 pkgs/by-name/ta/takeovercheck/package.nix
 create mode 100644 pkgs/by-name/tl/tlsaudit/package.nix
 create mode 100644 pkgs/by-name/tr/trustaudit/package.nix
 create mode 100644 pkgs/by-name/ur/urlharvest/package.nix
 create mode 100644 pkgs/by-name/us/userenum/package.nix
 create mode 100644 pkgs/by-name/ve/versionhunter/package.nix
 create mode 100644 pkgs/by-name/vi/virtaudit/package.nix
 create mode 100644 pkgs/by-name/vo/voipaudit/package.nix
 create mode 100644 pkgs/by-name/we/webinventory/package.nix
 create mode 100644 pkgs/by-name/we/webposture/package.nix
 create mode 100644 pkgs/by-name/wi/wifiattackdetect/package.nix
 create mode 100644 pkgs/by-name/wi/wifibaseline/package.nix
 create mode 100644 pkgs/by-name/wi/wificrypto/package.nix
 create mode 100644 pkgs/by-name/wi/wifimap/package.nix
 create mode 100644 pkgs/by-name/wi/wifipolicy/package.nix
 create mode 100644 pkgs/by-name/wi/wifisurvey/package.nix
 create mode 100644 pkgs/by-name/wi/wifitimeline/package.nix
 create mode 100644 pkgs/by-name/wi/winrmaudit/package.nix
 create mode 100644 pkgs/by-name/wl/wlanprofileaudit/package.nix
 create mode 100644 pkgs/by-name/wp/wpadcheck/package.nix
 create mode 100644 pkgs/by-name/wp/wpsaudit/package.nix
 create mode 100644 pkgs/by-name/ws/wsusaudit/package.nix
 create mode 100644 pkgs/by-name/ze/zerologoncheck/package.nix
 create mode 100644 pkgs/development/python-modules/pentest-toolkit/default.nix

diff --git a/pkgs/by-name/ac/aclaudit/package.nix b/pkgs/by-name/ac/aclaudit/package.nix
new file mode 100644
index 000000000000..cfb38daf7176
--- /dev/null
+++ b/pkgs/by-name/ac/aclaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-aclaudit
diff --git a/pkgs/by-name/ad/adcsaudit/package.nix b/pkgs/by-name/ad/adcsaudit/package.nix
new file mode 100644
index 000000000000..799cb266f9be
--- /dev/null
+++ b/pkgs/by-name/ad/adcsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-adcsaudit
diff --git a/pkgs/by-name/ad/adidnsaudit/package.nix b/pkgs/by-name/ad/adidnsaudit/package.nix
new file mode 100644
index 000000000000..7ecfdb80c965
--- /dev/null
+++ b/pkgs/by-name/ad/adidnsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-adidnsaudit
diff --git a/pkgs/by-name/ad/adposture/package.nix b/pkgs/by-name/ad/adposture/package.nix
new file mode 100644
index 000000000000..8292095e987a
--- /dev/null
+++ b/pkgs/by-name/ad/adposture/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-adposture
diff --git a/pkgs/by-name/ap/apiauthz/package.nix b/pkgs/by-name/ap/apiauthz/package.nix
new file mode 100644
index 000000000000..0fe31e8b3a46
--- /dev/null
+++ b/pkgs/by-name/ap/apiauthz/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-apiauthz
diff --git a/pkgs/by-name/as/assetdiscovery/package.nix b/pkgs/by-name/as/assetdiscovery/package.nix
new file mode 100644
index 000000000000..14e81e757d7d
--- /dev/null
+++ b/pkgs/by-name/as/assetdiscovery/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-assetdiscovery
diff --git a/pkgs/by-name/ba/backupexposure/package.nix b/pkgs/by-name/ba/backupexposure/package.nix
new file mode 100644
index 000000000000..c21ba4c942e4
--- /dev/null
+++ b/pkgs/by-name/ba/backupexposure/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-backupexposure
diff --git a/pkgs/by-name/bl/bleaudit/package.nix b/pkgs/by-name/bl/bleaudit/package.nix
new file mode 100644
index 000000000000..5295a5949c7f
--- /dev/null
+++ b/pkgs/by-name/bl/bleaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-bleaudit
diff --git a/pkgs/by-name/ca/cameraaudit/package.nix b/pkgs/by-name/ca/cameraaudit/package.nix
new file mode 100644
index 000000000000..b10abea058be
--- /dev/null
+++ b/pkgs/by-name/ca/cameraaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-cameraaudit
diff --git a/pkgs/by-name/cl/cleartextaudit/package.nix b/pkgs/by-name/cl/cleartextaudit/package.nix
new file mode 100644
index 000000000000..91f99e7d3aee
--- /dev/null
+++ b/pkgs/by-name/cl/cleartextaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-cleartextaudit
diff --git a/pkgs/by-name/cl/cleartextsniff/package.nix b/pkgs/by-name/cl/cleartextsniff/package.nix
new file mode 100644
index 000000000000..ea423eed917c
--- /dev/null
+++ b/pkgs/by-name/cl/cleartextsniff/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-cleartextsniff
diff --git a/pkgs/by-name/cl/clientprobeaudit/package.nix b/pkgs/by-name/cl/clientprobeaudit/package.nix
new file mode 100644
index 000000000000..63df4e13d5bb
--- /dev/null
+++ b/pkgs/by-name/cl/clientprobeaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-clientprobeaudit
diff --git a/pkgs/by-name/cl/cloudbuckethunt/package.nix b/pkgs/by-name/cl/cloudbuckethunt/package.nix
new file mode 100644
index 000000000000..c052ecaf3b6a
--- /dev/null
+++ b/pkgs/by-name/cl/cloudbuckethunt/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-cloudbuckethunt
diff --git a/pkgs/by-name/co/codeleakhunt/package.nix b/pkgs/by-name/co/codeleakhunt/package.nix
new file mode 100644
index 000000000000..8cf295d7bfbd
--- /dev/null
+++ b/pkgs/by-name/co/codeleakhunt/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-codeleakhunt
diff --git a/pkgs/by-name/co/coercionsurface/package.nix b/pkgs/by-name/co/coercionsurface/package.nix
new file mode 100644
index 000000000000..f0d47d9f2b3c
--- /dev/null
+++ b/pkgs/by-name/co/coercionsurface/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-coercionsurface
diff --git a/pkgs/by-name/co/configaudit/package.nix b/pkgs/by-name/co/configaudit/package.nix
new file mode 100644
index 000000000000..ea72d5efa007
--- /dev/null
+++ b/pkgs/by-name/co/configaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-configaudit
diff --git a/pkgs/by-name/co/contenthunter/package.nix b/pkgs/by-name/co/contenthunter/package.nix
new file mode 100644
index 000000000000..77bcd2decec3
--- /dev/null
+++ b/pkgs/by-name/co/contenthunter/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-contenthunter
diff --git a/pkgs/by-name/db/dbexposure/package.nix b/pkgs/by-name/db/dbexposure/package.nix
new file mode 100644
index 000000000000..37e9268c8bb1
--- /dev/null
+++ b/pkgs/by-name/db/dbexposure/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-dbexposure
diff --git a/pkgs/by-name/dc/dcvulncheck/package.nix b/pkgs/by-name/dc/dcvulncheck/package.nix
new file mode 100644
index 000000000000..64944f5535e1
--- /dev/null
+++ b/pkgs/by-name/dc/dcvulncheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-dcvulncheck
diff --git a/pkgs/by-name/de/defaultlogin/package.nix b/pkgs/by-name/de/defaultlogin/package.nix
new file mode 100644
index 000000000000..e67e29eba9d2
--- /dev/null
+++ b/pkgs/by-name/de/defaultlogin/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-defaultlogin
diff --git a/pkgs/by-name/de/delegationaudit/package.nix b/pkgs/by-name/de/delegationaudit/package.nix
new file mode 100644
index 000000000000..ec862e142568
--- /dev/null
+++ b/pkgs/by-name/de/delegationaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-delegationaudit
diff --git a/pkgs/by-name/de/devopsexposure/package.nix b/pkgs/by-name/de/devopsexposure/package.nix
new file mode 100644
index 000000000000..619e8256b552
--- /dev/null
+++ b/pkgs/by-name/de/devopsexposure/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-devopsexposure
diff --git a/pkgs/by-name/dh/dhcpaudit/package.nix b/pkgs/by-name/dh/dhcpaudit/package.nix
new file mode 100644
index 000000000000..60cd41c94626
--- /dev/null
+++ b/pkgs/by-name/dh/dhcpaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-dhcpaudit
diff --git a/pkgs/by-name/dn/dnsaudit/package.nix b/pkgs/by-name/dn/dnsaudit/package.nix
new file mode 100644
index 000000000000..8d3c8e300333
--- /dev/null
+++ b/pkgs/by-name/dn/dnsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-dnsaudit
diff --git a/pkgs/by-name/en/enterprisewifiaudit/package.nix b/pkgs/by-name/en/enterprisewifiaudit/package.nix
new file mode 100644
index 000000000000..161f791bdf71
--- /dev/null
+++ b/pkgs/by-name/en/enterprisewifiaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-enterprisewifiaudit
diff --git a/pkgs/by-name/ex/exchangeaudit/package.nix b/pkgs/by-name/ex/exchangeaudit/package.nix
new file mode 100644
index 000000000000..1e9f703ddcff
--- /dev/null
+++ b/pkgs/by-name/ex/exchangeaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-exchangeaudit
diff --git a/pkgs/by-name/fi/findingscorrelate/package.nix b/pkgs/by-name/fi/findingscorrelate/package.nix
new file mode 100644
index 000000000000..a6796bfed723
--- /dev/null
+++ b/pkgs/by-name/fi/findingscorrelate/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-findingscorrelate
diff --git a/pkgs/by-name/ft/ftpaudit/package.nix b/pkgs/by-name/ft/ftpaudit/package.nix
new file mode 100644
index 000000000000..7e96ef0c5c5c
--- /dev/null
+++ b/pkgs/by-name/ft/ftpaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-ftpaudit
diff --git a/pkgs/by-name/gp/gpphunter/package.nix b/pkgs/by-name/gp/gpphunter/package.nix
new file mode 100644
index 000000000000..d10011a0ce0b
--- /dev/null
+++ b/pkgs/by-name/gp/gpphunter/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-gpphunter
diff --git a/pkgs/by-name/gu/guestnetaudit/package.nix b/pkgs/by-name/gu/guestnetaudit/package.nix
new file mode 100644
index 000000000000..dc56e592c79e
--- /dev/null
+++ b/pkgs/by-name/gu/guestnetaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-guestnetaudit
diff --git a/pkgs/by-name/ho/hostconfigaudit/package.nix b/pkgs/by-name/ho/hostconfigaudit/package.nix
new file mode 100644
index 000000000000..a2d157bf142e
--- /dev/null
+++ b/pkgs/by-name/ho/hostconfigaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-hostconfigaudit
diff --git a/pkgs/by-name/ho/hostsweep/package.nix b/pkgs/by-name/ho/hostsweep/package.nix
new file mode 100644
index 000000000000..17619ea39666
--- /dev/null
+++ b/pkgs/by-name/ho/hostsweep/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-hostsweep
diff --git a/pkgs/by-name/hy/hybrididentityaudit/package.nix b/pkgs/by-name/hy/hybrididentityaudit/package.nix
new file mode 100644
index 000000000000..72cef68f8002
--- /dev/null
+++ b/pkgs/by-name/hy/hybrididentityaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-hybrididentityaudit
diff --git a/pkgs/by-name/ic/icsaudit/package.nix b/pkgs/by-name/ic/icsaudit/package.nix
new file mode 100644
index 000000000000..871535db4716
--- /dev/null
+++ b/pkgs/by-name/ic/icsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-icsaudit
diff --git a/pkgs/by-name/in/infraaudit/package.nix b/pkgs/by-name/in/infraaudit/package.nix
new file mode 100644
index 000000000000..ef21514e9cfa
--- /dev/null
+++ b/pkgs/by-name/in/infraaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-infraaudit
diff --git a/pkgs/by-name/ip/ipmiaudit/package.nix b/pkgs/by-name/ip/ipmiaudit/package.nix
new file mode 100644
index 000000000000..76eb368c2567
--- /dev/null
+++ b/pkgs/by-name/ip/ipmiaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-ipmiaudit
diff --git a/pkgs/by-name/ip/ipv6audit/package.nix b/pkgs/by-name/ip/ipv6audit/package.nix
new file mode 100644
index 000000000000..cbab20c28ee2
--- /dev/null
+++ b/pkgs/by-name/ip/ipv6audit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-ipv6audit
diff --git a/pkgs/by-name/ke/kerberosaudit/package.nix b/pkgs/by-name/ke/kerberosaudit/package.nix
new file mode 100644
index 000000000000..070e729a792d
--- /dev/null
+++ b/pkgs/by-name/ke/kerberosaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-kerberosaudit
diff --git a/pkgs/by-name/l2/l2audit/package.nix b/pkgs/by-name/l2/l2audit/package.nix
new file mode 100644
index 000000000000..6e5b026f97a2
--- /dev/null
+++ b/pkgs/by-name/l2/l2audit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-l2audit
diff --git a/pkgs/by-name/la/lapsaudit/package.nix b/pkgs/by-name/la/lapsaudit/package.nix
new file mode 100644
index 000000000000..de2d54d69e54
--- /dev/null
+++ b/pkgs/by-name/la/lapsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-lapsaudit
diff --git a/pkgs/by-name/ld/ldapaudit/package.nix b/pkgs/by-name/ld/ldapaudit/package.nix
new file mode 100644
index 000000000000..4538687f5780
--- /dev/null
+++ b/pkgs/by-name/ld/ldapaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-ldapaudit
diff --git a/pkgs/by-name/le/legacywindows/package.nix b/pkgs/by-name/le/legacywindows/package.nix
new file mode 100644
index 000000000000..51f313ea9c9f
--- /dev/null
+++ b/pkgs/by-name/le/legacywindows/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-legacywindows
diff --git a/pkgs/by-name/li/linuxaudit/package.nix b/pkgs/by-name/li/linuxaudit/package.nix
new file mode 100644
index 000000000000..03f989537c4b
--- /dev/null
+++ b/pkgs/by-name/li/linuxaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-linuxaudit
diff --git a/pkgs/by-name/ma/maqcheck/package.nix b/pkgs/by-name/ma/maqcheck/package.nix
new file mode 100644
index 000000000000..7fcd0be9c3da
--- /dev/null
+++ b/pkgs/by-name/ma/maqcheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-maqcheck
diff --git a/pkgs/by-name/mi/middlewareexposure/package.nix b/pkgs/by-name/mi/middlewareexposure/package.nix
new file mode 100644
index 000000000000..f4d6f9b380a9
--- /dev/null
+++ b/pkgs/by-name/mi/middlewareexposure/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-middlewareexposure
diff --git a/pkgs/by-name/na/nacaudit/package.nix b/pkgs/by-name/na/nacaudit/package.nix
new file mode 100644
index 000000000000..31b33305b1de
--- /dev/null
+++ b/pkgs/by-name/na/nacaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-nacaudit
diff --git a/pkgs/by-name/na/nameresaudit/package.nix b/pkgs/by-name/na/nameresaudit/package.nix
new file mode 100644
index 000000000000..75eb64c13b18
--- /dev/null
+++ b/pkgs/by-name/na/nameresaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-nameresaudit
diff --git a/pkgs/by-name/nf/nfsaudit/package.nix b/pkgs/by-name/nf/nfsaudit/package.nix
new file mode 100644
index 000000000000..bbcb9603385a
--- /dev/null
+++ b/pkgs/by-name/nf/nfsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-nfsaudit
diff --git a/pkgs/by-name/nt/ntpaudit/package.nix b/pkgs/by-name/nt/ntpaudit/package.nix
new file mode 100644
index 000000000000..68b12d4c9dea
--- /dev/null
+++ b/pkgs/by-name/nt/ntpaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-ntpaudit
diff --git a/pkgs/by-name/pa/panelhunter/package.nix b/pkgs/by-name/pa/panelhunter/package.nix
new file mode 100644
index 000000000000..84418cecef43
--- /dev/null
+++ b/pkgs/by-name/pa/panelhunter/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-panelhunter
diff --git a/pkgs/by-name/pe/pentestrunner/package.nix b/pkgs/by-name/pe/pentestrunner/package.nix
new file mode 100644
index 000000000000..55e35b691d10
--- /dev/null
+++ b/pkgs/by-name/pe/pentestrunner/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-pentestrunner
diff --git a/pkgs/by-name/po/portprobe/package.nix b/pkgs/by-name/po/portprobe/package.nix
new file mode 100644
index 000000000000..5073ad00840f
--- /dev/null
+++ b/pkgs/by-name/po/portprobe/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-portprobe
diff --git a/pkgs/by-name/pr/pre2kaudit/package.nix b/pkgs/by-name/pr/pre2kaudit/package.nix
new file mode 100644
index 000000000000..c1986d223d7a
--- /dev/null
+++ b/pkgs/by-name/pr/pre2kaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-pre2kaudit
diff --git a/pkgs/by-name/pr/printeraudit/package.nix b/pkgs/by-name/pr/printeraudit/package.nix
new file mode 100644
index 000000000000..843548fef0df
--- /dev/null
+++ b/pkgs/by-name/pr/printeraudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-printeraudit
diff --git a/pkgs/by-name/rd/rdpaudit/package.nix b/pkgs/by-name/rd/rdpaudit/package.nix
new file mode 100644
index 000000000000..9718668f82ed
--- /dev/null
+++ b/pkgs/by-name/rd/rdpaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-rdpaudit
diff --git a/pkgs/by-name/re/relaysurface/package.nix b/pkgs/by-name/re/relaysurface/package.nix
new file mode 100644
index 000000000000..83fc4d504c58
--- /dev/null
+++ b/pkgs/by-name/re/relaysurface/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-relaysurface
diff --git a/pkgs/by-name/re/remoteaccessaudit/package.nix b/pkgs/by-name/re/remoteaccessaudit/package.nix
new file mode 100644
index 000000000000..0eb70c5ae8a4
--- /dev/null
+++ b/pkgs/by-name/re/remoteaccessaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-remoteaccessaudit
diff --git a/pkgs/by-name/ro/rogueapdetect/package.nix b/pkgs/by-name/ro/rogueapdetect/package.nix
new file mode 100644
index 000000000000..979116b63ee2
--- /dev/null
+++ b/pkgs/by-name/ro/rogueapdetect/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-rogueapdetect
diff --git a/pkgs/by-name/rp/rpcmap/package.nix b/pkgs/by-name/rp/rpcmap/package.nix
new file mode 100644
index 000000000000..3cb65fc8071d
--- /dev/null
+++ b/pkgs/by-name/rp/rpcmap/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-rpcmap
diff --git a/pkgs/by-name/sc/sccmaudit/package.nix b/pkgs/by-name/sc/sccmaudit/package.nix
new file mode 100644
index 000000000000..7e2de1baa78a
--- /dev/null
+++ b/pkgs/by-name/sc/sccmaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-sccmaudit
diff --git a/pkgs/by-name/se/segmentcheck/package.nix b/pkgs/by-name/se/segmentcheck/package.nix
new file mode 100644
index 000000000000..39ffd0116b20
--- /dev/null
+++ b/pkgs/by-name/se/segmentcheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-segmentcheck
diff --git a/pkgs/by-name/sh/sharesecrets/package.nix b/pkgs/by-name/sh/sharesecrets/package.nix
new file mode 100644
index 000000000000..850fff792444
--- /dev/null
+++ b/pkgs/by-name/sh/sharesecrets/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-sharesecrets
diff --git a/pkgs/by-name/sm/smbaudit/package.nix b/pkgs/by-name/sm/smbaudit/package.nix
new file mode 100644
index 000000000000..a31192162aea
--- /dev/null
+++ b/pkgs/by-name/sm/smbaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-smbaudit
diff --git a/pkgs/by-name/sm/smbvulncheck/package.nix b/pkgs/by-name/sm/smbvulncheck/package.nix
new file mode 100644
index 000000000000..40d1e8645972
--- /dev/null
+++ b/pkgs/by-name/sm/smbvulncheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-smbvulncheck
diff --git a/pkgs/by-name/sm/smtpaudit/package.nix b/pkgs/by-name/sm/smtpaudit/package.nix
new file mode 100644
index 000000000000..b51f1ed2ca0f
--- /dev/null
+++ b/pkgs/by-name/sm/smtpaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-smtpaudit
diff --git a/pkgs/by-name/sn/snmpaudit/package.nix b/pkgs/by-name/sn/snmpaudit/package.nix
new file mode 100644
index 000000000000..ad93b5db2978
--- /dev/null
+++ b/pkgs/by-name/sn/snmpaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-snmpaudit
diff --git a/pkgs/by-name/ss/sshaudit/package.nix b/pkgs/by-name/ss/sshaudit/package.nix
new file mode 100644
index 000000000000..40fc4c67c688
--- /dev/null
+++ b/pkgs/by-name/ss/sshaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-sshaudit
diff --git a/pkgs/by-name/st/storageaudit/package.nix b/pkgs/by-name/st/storageaudit/package.nix
new file mode 100644
index 000000000000..88e31696f2ff
--- /dev/null
+++ b/pkgs/by-name/st/storageaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-storageaudit
diff --git a/pkgs/by-name/su/subdomainhunt/package.nix b/pkgs/by-name/su/subdomainhunt/package.nix
new file mode 100644
index 000000000000..5b7e3b631586
--- /dev/null
+++ b/pkgs/by-name/su/subdomainhunt/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-subdomainhunt
diff --git a/pkgs/by-name/ta/takeovercheck/package.nix b/pkgs/by-name/ta/takeovercheck/package.nix
new file mode 100644
index 000000000000..81a10f3db798
--- /dev/null
+++ b/pkgs/by-name/ta/takeovercheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-takeovercheck
diff --git a/pkgs/by-name/tl/tlsaudit/package.nix b/pkgs/by-name/tl/tlsaudit/package.nix
new file mode 100644
index 000000000000..1a44f80fc6fe
--- /dev/null
+++ b/pkgs/by-name/tl/tlsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-tlsaudit
diff --git a/pkgs/by-name/tr/trustaudit/package.nix b/pkgs/by-name/tr/trustaudit/package.nix
new file mode 100644
index 000000000000..818e6923fb35
--- /dev/null
+++ b/pkgs/by-name/tr/trustaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-trustaudit
diff --git a/pkgs/by-name/ur/urlharvest/package.nix b/pkgs/by-name/ur/urlharvest/package.nix
new file mode 100644
index 000000000000..eaba9ea98e50
--- /dev/null
+++ b/pkgs/by-name/ur/urlharvest/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-urlharvest
diff --git a/pkgs/by-name/us/userenum/package.nix b/pkgs/by-name/us/userenum/package.nix
new file mode 100644
index 000000000000..857a327313be
--- /dev/null
+++ b/pkgs/by-name/us/userenum/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-userenum
diff --git a/pkgs/by-name/ve/versionhunter/package.nix b/pkgs/by-name/ve/versionhunter/package.nix
new file mode 100644
index 000000000000..4e10b4d2911f
--- /dev/null
+++ b/pkgs/by-name/ve/versionhunter/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-versionhunter
diff --git a/pkgs/by-name/vi/virtaudit/package.nix b/pkgs/by-name/vi/virtaudit/package.nix
new file mode 100644
index 000000000000..f54c212ba45c
--- /dev/null
+++ b/pkgs/by-name/vi/virtaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-virtaudit
diff --git a/pkgs/by-name/vo/voipaudit/package.nix b/pkgs/by-name/vo/voipaudit/package.nix
new file mode 100644
index 000000000000..36c41d40c577
--- /dev/null
+++ b/pkgs/by-name/vo/voipaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-voipaudit
diff --git a/pkgs/by-name/we/webinventory/package.nix b/pkgs/by-name/we/webinventory/package.nix
new file mode 100644
index 000000000000..c13ebba0b654
--- /dev/null
+++ b/pkgs/by-name/we/webinventory/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-webinventory
diff --git a/pkgs/by-name/we/webposture/package.nix b/pkgs/by-name/we/webposture/package.nix
new file mode 100644
index 000000000000..c5318073f5d8
--- /dev/null
+++ b/pkgs/by-name/we/webposture/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-webposture
diff --git a/pkgs/by-name/wi/wifiattackdetect/package.nix b/pkgs/by-name/wi/wifiattackdetect/package.nix
new file mode 100644
index 000000000000..a273411d12d8
--- /dev/null
+++ b/pkgs/by-name/wi/wifiattackdetect/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wifiattackdetect
diff --git a/pkgs/by-name/wi/wifibaseline/package.nix b/pkgs/by-name/wi/wifibaseline/package.nix
new file mode 100644
index 000000000000..02d6272ee2b2
--- /dev/null
+++ b/pkgs/by-name/wi/wifibaseline/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wifibaseline
diff --git a/pkgs/by-name/wi/wificrypto/package.nix b/pkgs/by-name/wi/wificrypto/package.nix
new file mode 100644
index 000000000000..6137f93179e5
--- /dev/null
+++ b/pkgs/by-name/wi/wificrypto/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wificrypto
diff --git a/pkgs/by-name/wi/wifimap/package.nix b/pkgs/by-name/wi/wifimap/package.nix
new file mode 100644
index 000000000000..37bbc3f84c07
--- /dev/null
+++ b/pkgs/by-name/wi/wifimap/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wifimap
diff --git a/pkgs/by-name/wi/wifipolicy/package.nix b/pkgs/by-name/wi/wifipolicy/package.nix
new file mode 100644
index 000000000000..d27d3acb7e82
--- /dev/null
+++ b/pkgs/by-name/wi/wifipolicy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wifipolicy
diff --git a/pkgs/by-name/wi/wifisurvey/package.nix b/pkgs/by-name/wi/wifisurvey/package.nix
new file mode 100644
index 000000000000..0c79d5d61ed3
--- /dev/null
+++ b/pkgs/by-name/wi/wifisurvey/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wifisurvey
diff --git a/pkgs/by-name/wi/wifitimeline/package.nix b/pkgs/by-name/wi/wifitimeline/package.nix
new file mode 100644
index 000000000000..7b48b26e11af
--- /dev/null
+++ b/pkgs/by-name/wi/wifitimeline/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wifitimeline
diff --git a/pkgs/by-name/wi/winrmaudit/package.nix b/pkgs/by-name/wi/winrmaudit/package.nix
new file mode 100644
index 000000000000..2db43e1963fb
--- /dev/null
+++ b/pkgs/by-name/wi/winrmaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-winrmaudit
diff --git a/pkgs/by-name/wl/wlanprofileaudit/package.nix b/pkgs/by-name/wl/wlanprofileaudit/package.nix
new file mode 100644
index 000000000000..60c558c532d1
--- /dev/null
+++ b/pkgs/by-name/wl/wlanprofileaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wlanprofileaudit
diff --git a/pkgs/by-name/wp/wpadcheck/package.nix b/pkgs/by-name/wp/wpadcheck/package.nix
new file mode 100644
index 000000000000..b792412bde5e
--- /dev/null
+++ b/pkgs/by-name/wp/wpadcheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wpadcheck
diff --git a/pkgs/by-name/wp/wpsaudit/package.nix b/pkgs/by-name/wp/wpsaudit/package.nix
new file mode 100644
index 000000000000..046a687ee864
--- /dev/null
+++ b/pkgs/by-name/wp/wpsaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wpsaudit
diff --git a/pkgs/by-name/ws/wsusaudit/package.nix b/pkgs/by-name/ws/wsusaudit/package.nix
new file mode 100644
index 000000000000..d4e8148ab234
--- /dev/null
+++ b/pkgs/by-name/ws/wsusaudit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-wsusaudit
diff --git a/pkgs/by-name/ze/zerologoncheck/package.nix b/pkgs/by-name/ze/zerologoncheck/package.nix
new file mode 100644
index 000000000000..562b97f0054b
--- /dev/null
+++ b/pkgs/by-name/ze/zerologoncheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pentest-toolkit-zerologoncheck
diff --git a/pkgs/development/python-modules/pentest-toolkit/default.nix b/pkgs/development/python-modules/pentest-toolkit/default.nix
new file mode 100644
index 000000000000..61f682519ab8
--- /dev/null
+++ b/pkgs/development/python-modules/pentest-toolkit/default.nix
@@ -0,0 +1,323 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+let
+  version = "1.0.0";
+
+  mainSrc = fetchFromGitHub {
+    owner = "BegdeBekir";
+    repo = "PentestToolkit";
+    tag = "v${version}";
+    hash = "sha256-BaW0CFlnnEay2mcBxcF+HDcZvTBX+hxgWZZRXmi2zss=";
+  };
+
+  buildTool =
+    dirName: description:
+    let
+      pyName = lib.toLower dirName;
+    in
+    buildPythonPackage {
+      pname = pyName;
+      inherit version;
+      pyproject = true;
+
+      src = "${mainSrc}/tools/${dirName}";
+
+      build-system = [ setuptools ];
+
+      nativeCheckInputs = [ pytestCheckHook ];
+
+      pythonImportsCheck = [ pyName ];
+
+      meta = {
+        inherit description;
+        homepage = "https://github.com/BegdeBekir/PentestToolkit/tree/main/tools/${dirName}";
+        license = lib.licenses.mit;
+        maintainers = with lib.maintainers; [ fab ];
+        mainProgram = pyName;
+      };
+    };
+
+in
+{
+  pentest-toolkit-aclaudit = buildTool "ACLAudit"
+    "List ACE-based attack paths in Active Directory that any domain user can read";
+
+  pentest-toolkit-adcsaudit = buildTool "ADCSAudit"
+    "Find AD CS misconfigurations (ESC1-ESC16) with any domain user, without requesting a certificate";
+
+  pentest-toolkit-adidnsaudit = buildTool "ADIDNSAudit"
+    "Audit AD-integrated DNS zones for write-access misconfigurations and wildcard records";
+
+  pentest-toolkit-adposture = buildTool "ADPosture"
+    "Active Directory hygiene: password policies, privileged groups, stale accounts and end-of-life computers";
+
+  pentest-toolkit-apiauthz = buildTool "APIAuthz"
+    "Replay every OpenAPI endpoint as anonymous and unauthorized users to detect OWASP API Top 10 auth flaws";
+
+  pentest-toolkit-assetdiscovery = buildTool "AssetDiscovery"
+    "Resolve a domain or company name to its networks, providers and sister domains";
+
+  pentest-toolkit-backupexposure = buildTool "BackupExposure"
+    "Find backup systems reachable from a workstation that expose data without authentication";
+
+  pentest-toolkit-bleaudit = buildTool "BLEAudit"
+    "List BLE devices in range from their advertisements alone";
+
+  pentest-toolkit-cameraaudit = buildTool "CameraAudit"
+    "Identify network cameras and check unauthenticated stream, snapshot and ONVIF access";
+
+  pentest-toolkit-cleartextaudit = buildTool "CleartextAudit"
+    "Find services on the internal network that accept passwords in clear text";
+
+  pentest-toolkit-cleartextsniff = buildTool "CleartextSniff"
+    "Capture and report clear-text credentials from live network traffic or pcap files";
+
+  pentest-toolkit-clientprobeaudit = buildTool "ClientProbeAudit"
+    "List wireless clients and what their probe requests reveal (remembered SSIDs, real MACs)";
+
+  pentest-toolkit-cloudbuckethunt = buildTool "CloudBucketHunt"
+    "Find publicly readable S3, GCS and Azure buckets for a given organisation";
+
+  pentest-toolkit-codeleakhunt = buildTool "CodeLeakHunt"
+    "Search GitHub for secrets and credentials associated with a company's domains";
+
+  pentest-toolkit-coercionsurface = buildTool "CoercionSurface"
+    "Map authentication-coercion vectors (PrinterBug, PetitPotam, DFSCoerce) on the network";
+
+  pentest-toolkit-configaudit = buildTool "ConfigAudit"
+    "Audit network-device config backups for clear-text passwords, weak rules and missing hardening";
+
+  pentest-toolkit-contenthunter = buildTool "ContentHunter"
+    "Find exposed .git, .env, dumps, backups, AWS keys and API endpoints in web applications";
+
+  pentest-toolkit-dbexposure = buildTool "DBExposure"
+    "Find databases and data stores open to anyone on the network without authentication";
+
+  pentest-toolkit-dcvulncheck = buildTool "DCVulnCheck"
+    "Check domain controllers for noPac, BadSuccessor, unsupported Windows and misconfigured RODCs";
+
+  pentest-toolkit-defaultlogin = buildTool "DefaultLogin"
+    "Test services for vendor-default credentials with an explicit opt-in flag";
+
+  pentest-toolkit-delegationaudit = buildTool "DelegationAudit"
+    "Map Kerberos delegation (unconstrained, constrained, RBCD) and flag paths to domain controllers";
+
+  pentest-toolkit-devopsexposure = buildTool "DevOpsExposure"
+    "Find DevOps services (Docker, Kubernetes, Jenkins, Vault, etc.) open to the internal network";
+
+  pentest-toolkit-dhcpaudit = buildTool "DHCPAudit"
+    "Discover DHCP servers on a segment and report what each hands out including WPAD and PXE options";
+
+  pentest-toolkit-dnsaudit = buildTool "DNSAudit"
+    "Audit DNS servers for zone transfers, unsigned dynamic updates and open recursion";
+
+  pentest-toolkit-enterprisewifiaudit = buildTool "EnterpriseWiFiAudit"
+    "Audit WPA2/WPA3-Enterprise: outer identity leakage, weak EAP methods and RADIUS certificate";
+
+  pentest-toolkit-exchangeaudit = buildTool "ExchangeAudit"
+    "Find Exchange front ends, determine patch level and list Basic-auth endpoints";
+
+  pentest-toolkit-findingscorrelate = buildTool "FindingsCorrelate"
+    "Correlate findings from multiple PentestToolkit reports into complete attack chains";
+
+  pentest-toolkit-ftpaudit = buildTool "FTPAudit"
+    "Audit FTP servers for anonymous login, world-writable folders, bounce and known vulnerable versions";
+
+  pentest-toolkit-gpphunter = buildTool "GPPHunter"
+    "Find and decrypt Group Policy Preferences passwords (cpassword, MS14-025) on SYSVOL";
+
+  pentest-toolkit-guestnetaudit = buildTool "GuestNetAudit"
+    "Test guest Wi-Fi or visitor port isolation from corporate hosts and infrastructure";
+
+  pentest-toolkit-hostconfigaudit = buildTool "HostConfigAudit"
+    "Read Windows security settings remotely to identify credential-theft and relay risks";
+
+  pentest-toolkit-hostsweep = buildTool "HostSweep"
+    "Find every live host on an internal network using ICMP, TCP, NetBIOS and ARP";
+
+  pentest-toolkit-hybrididentityaudit = buildTool "HybridIdentityAudit"
+    "Find Active Directory objects connecting the domain to Entra ID and tier-0 hybrid paths";
+
+  pentest-toolkit-icsaudit = buildTool "ICSAudit"
+    "Identify industrial (OT/ICS) devices reachable from the IT network with read-only probes";
+
+  pentest-toolkit-infraaudit = buildTool "InfraAudit"
+    "Find network-infrastructure weaknesses: Cisco Smart Install, TFTP config access and HSRP/VRRP";
+
+  pentest-toolkit-ipmiaudit = buildTool "IPMIAudit"
+    "Audit BMCs for cipher-suite 0 bypass, RAKP flaw, anonymous login and weak authentication";
+
+  pentest-toolkit-ipv6audit = buildTool "IPv6Audit"
+    "Find unmanaged IPv6: DHCPv6-asking clients, rogue RAs, DHCPv6 servers and missing GPO restrictions";
+
+  pentest-toolkit-kerberosaudit = buildTool "KerberosAudit"
+    "Find AS-REP-roastable and Kerberoastable accounts and weak encryption without requesting ticket hashes";
+
+  pentest-toolkit-l2audit = buildTool "L2Audit"
+    "Listen for Layer-2 attack frames (trunk negotiation, gateway takeover, root-bridge) from pcap or live";
+
+  pentest-toolkit-lapsaudit = buildTool "LAPSAudit"
+    "Audit LAPS coverage, rotation gaps and groups that can read local administrator passwords";
+
+  pentest-toolkit-ldapaudit = buildTool "LDAPAudit"
+    "Audit domain controller LDAP: signing, channel binding, anonymous search and functional levels";
+
+  pentest-toolkit-legacywindows = buildTool "LegacyWindows"
+    "Find end-of-life Windows, SMBv1 and MS17-010 from NTLM handshakes without credentials";
+
+  pentest-toolkit-linuxaudit = buildTool "LinuxAudit"
+    "Audit a Linux host for privilege-escalation paths from a low-privilege read-only account";
+
+  pentest-toolkit-maqcheck = buildTool "MAQCheck"
+    "Find who can add computer accounts to the domain and which accounts already were created this way";
+
+  pentest-toolkit-middlewareexposure = buildTool "MiddlewareExposure"
+    "Audit Java app servers, brokers and big-data interfaces for open management and RCE versions";
+
+  pentest-toolkit-nacaudit = buildTool "NACAudit"
+    "Test a wall port for 802.1X enforcement, pre-auth reachability and EAP methods";
+
+  pentest-toolkit-nameresaudit = buildTool "NameResAudit"
+    "Detect LLMNR, NBT-NS and mDNS queries susceptible to Responder poisoning";
+
+  pentest-toolkit-nfsaudit = buildTool "NFSAudit"
+    "Audit NFS exports and ONC RPC services for world-readable shares and root-squash misconfigs";
+
+  pentest-toolkit-ntpaudit = buildTool "NTPAudit"
+    "Audit NTP servers for mode-6 disclosure, MONLIST amplification and vulnerable versions";
+
+  pentest-toolkit-panelhunter = buildTool "PanelHunter"
+    "Sweep web ports for admin panels (iDRAC, ESXi, FortiGate, etc.) and flag default credentials";
+
+  pentest-toolkit-pentestrunner = buildTool "PentestRunner"
+    "Orchestrate the full PentestToolkit in pentest order and collect all results to one folder";
+
+  pentest-toolkit-portprobe = buildTool "PortProbe"
+    "Fast TCP connect scanner with service and version identification and safe UDP probes";
+
+  pentest-toolkit-pre2kaudit = buildTool "Pre2kAudit"
+    "Find pre-Windows-2000 computer accounts still using the computer name as password";
+
+  pentest-toolkit-printeraudit = buildTool "PrinterAudit"
+    "Audit network printers for open PJL, readable file systems and unauthenticated job listings";
+
+  pentest-toolkit-rdpaudit = buildTool "RDPAudit"
+    "Audit RDP listeners: NLA, legacy RC4 security, TLS version, certificate and BlueKeep-era hosts";
+
+  pentest-toolkit-relaysurface = buildTool "RelaySurface"
+    "Map NTLM relay targets: SMB without signing, LDAP without binding and AD CS Web Enrollment";
+
+  pentest-toolkit-remoteaccessaudit = buildTool "RemoteAccessAudit"
+    "Find VNC and X11 servers without authentication and third-party remote-admin tools on the LAN";
+
+  pentest-toolkit-rogueapdetect = buildTool "RogueAPDetect"
+    "Detect rogue access points, evil twins and karma/MANA responders against a corporate WLAN allowlist";
+
+  pentest-toolkit-rpcmap = buildTool "RPCMap"
+    "Dump the RPC endpoint mapper anonymously and name coercion and remote-execution endpoints";
+
+  pentest-toolkit-sccmaudit = buildTool "SCCMAudit"
+    "Audit SCCM/ConfigMgr for anonymous package access, unauthenticated AdminService and PXE risks";
+
+  pentest-toolkit-segmentcheck = buildTool "SegmentCheck"
+    "Verify network segmentation claims by probing defined zones and reporting per-port results";
+
+  pentest-toolkit-sharesecrets = buildTool "ShareSecrets"
+    "Crawl readable SMB shares for passwords, keys, vaults and cloud credentials (secrets masked)";
+
+  pentest-toolkit-smbaudit = buildTool "SMBAudit"
+    "Audit SMB servers: signing, SMBv1, dialects, null sessions, guest access and share permissions";
+
+  pentest-toolkit-smbvulncheck = buildTool "SMBVulnCheck"
+    "Check SMB servers for EternalBlue, DoublePulsar, SMBGhost and SambaCry in one pass";
+
+  pentest-toolkit-smtpaudit = buildTool "SMTPAudit"
+    "Audit mail servers for open relay, user enumeration, spoofing and NTLM domain leakage";
+
+  pentest-toolkit-snmpaudit = buildTool "SNMPAudit"
+    "Find SNMP agents with default communities and report what they expose without changing anything";
+
+  pentest-toolkit-sshaudit = buildTool "SSHAudit"
+    "Audit SSH servers for SSH-1, weak algorithms, Terrapin, cloned host keys and vulnerable versions";
+
+  pentest-toolkit-storageaudit = buildTool "StorageAudit"
+    "Find iSCSI targets, AFP servers and NAS consoles accessible without authentication";
+
+  pentest-toolkit-subdomainhunt = buildTool "SubdomainHunt"
+    "Enumerate subdomains using eight public sources, AXFR, wordlists and permutations";
+
+  pentest-toolkit-takeovercheck = buildTool "TakeoverCheck"
+    "Find dangling DNS records pointing to resources anyone can claim";
+
+  pentest-toolkit-tlsaudit = buildTool "TLSAudit"
+    "Audit TLS services for old protocols, weak ciphers, compression, renegotiation and bad certificates";
+
+  pentest-toolkit-trustaudit = buildTool "TrustAudit"
+    "Audit Active Directory trusts: SID filtering, SID history, TGT delegation and foreign admin accounts";
+
+  pentest-toolkit-urlharvest = buildTool "URLHarvest"
+    "Extract tokens, backup files, old API versions and testable parameters from web archive URLs";
+
+  pentest-toolkit-userenum = buildTool "UserEnum"
+    "Enumerate domain user names through anonymous SAMR, LSA cycling and LDAP without login events";
+
+  pentest-toolkit-versionhunter = buildTool "VersionHunter"
+    "Find end-of-life software and versions with known CVEs from service banners";
+
+  pentest-toolkit-virtaudit = buildTool "VirtAudit"
+    "Audit ESXi/vCenter build versions for support status and ransomware-targeted CVEs";
+
+  pentest-toolkit-voipaudit = buildTool "VoIPAudit"
+    "Audit SIP servers, IP-phone config file exposure and SRTP absence from captures";
+
+  pentest-toolkit-webinventory = buildTool "WebInventory"
+    "Inventory every internal web server with technology detection, auth scheme and common misconfigs";
+
+  pentest-toolkit-webposture = buildTool "WebPosture"
+    "Grade external web sites for CORS, Host-header injection, missing HTTPS and session flags";
+
+  pentest-toolkit-wifiattackdetect = buildTool "WiFiAttackDetect"
+    "Detect deauth floods, spoofed frames, beacon floods, cloned BSSIDs and karma APs passively";
+
+  pentest-toolkit-wifibaseline = buildTool "WiFiBaseline"
+    "Record the wireless environment and detect new or changed access points on return visits";
+
+  pentest-toolkit-wificrypto = buildTool "WiFiCrypto"
+    "Grade every visible wireless network's cryptographic protection from beacon announcements";
+
+  pentest-toolkit-wifimap = buildTool "WiFiMap"
+    "Map wireless coverage by logging per-location captures during a site walk";
+
+  pentest-toolkit-wifipolicy = buildTool "WiFiPolicy"
+    "Detect access points that violate a JSON-defined corporate WLAN policy";
+
+  pentest-toolkit-wifisurvey = buildTool "WiFiSurvey"
+    "Inventory access points on 2.4/5/6 GHz with generation, security, PMF and client list";
+
+  pentest-toolkit-wifitimeline = buildTool "WiFiTimeline"
+    "Build an event log of AP appearances, disappearances and client associations from a capture";
+
+  pentest-toolkit-winrmaudit = buildTool "WinRMAudit"
+    "Audit WinRM and OMI listeners: auth schemes, Identify request leakage and OMIGOD-vulnerable versions";
+
+  pentest-toolkit-wlanprofileaudit = buildTool "WLANProfileAudit"
+    "Check WLAN client profiles for acceptance of arbitrary RADIUS certificates";
+
+  pentest-toolkit-wpadcheck = buildTool "WPADCheck"
+    "Audit WPAD end-to-end: DNS record, PAC file serving, LLMNR fallback and GPO controls";
+
+  pentest-toolkit-wpsaudit = buildTool "WPSAudit"
+    "Find WPS-enabled APs and flag PIN-without-lockout, WPS 1.0 and device info disclosure";
+
+  pentest-toolkit-wsusaudit = buildTool "WSUSAudit"
+    "Audit WSUS for HTTP update serving, HTTP GPO policy and CVE-2025-59287 exposure";
+
+  pentest-toolkit-zerologoncheck = buildTool "ZeroLogonCheck"
+    "Test domain controllers for ZeroLogon (CVE-2020-1472) with zero-credential Netlogon auth only";
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 256415bbacde..d50a9a69eb70 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13854,6 +13854,101 @@ self: super: with self; {
 
   pexpect = callPackage ../development/python-modules/pexpect { };
 
+  inherit (callPackage ../development/python-modules/pentest-toolkit { })
+    pentest-toolkit-aclaudit
+    pentest-toolkit-adcsaudit
+    pentest-toolkit-adidnsaudit
+    pentest-toolkit-adposture
+    pentest-toolkit-apiauthz
+    pentest-toolkit-assetdiscovery
+    pentest-toolkit-backupexposure
+    pentest-toolkit-bleaudit
+    pentest-toolkit-cameraaudit
+    pentest-toolkit-cleartextaudit
+    pentest-toolkit-cleartextsniff
+    pentest-toolkit-clientprobeaudit
+    pentest-toolkit-cloudbuckethunt
+    pentest-toolkit-codeleakhunt
+    pentest-toolkit-coercionsurface
+    pentest-toolkit-configaudit
+    pentest-toolkit-contenthunter
+    pentest-toolkit-dbexposure
+    pentest-toolkit-dcvulncheck
+    pentest-toolkit-defaultlogin
+    pentest-toolkit-delegationaudit
+    pentest-toolkit-devopsexposure
+    pentest-toolkit-dhcpaudit
+    pentest-toolkit-dnsaudit
+    pentest-toolkit-enterprisewifiaudit
+    pentest-toolkit-exchangeaudit
+    pentest-toolkit-findingscorrelate
+    pentest-toolkit-ftpaudit
+    pentest-toolkit-gpphunter
+    pentest-toolkit-guestnetaudit
+    pentest-toolkit-hostconfigaudit
+    pentest-toolkit-hostsweep
+    pentest-toolkit-hybrididentityaudit
+    pentest-toolkit-icsaudit
+    pentest-toolkit-infraaudit
+    pentest-toolkit-ipmiaudit
+    pentest-toolkit-ipv6audit
+    pentest-toolkit-kerberosaudit
+    pentest-toolkit-l2audit
+    pentest-toolkit-lapsaudit
+    pentest-toolkit-ldapaudit
+    pentest-toolkit-legacywindows
+    pentest-toolkit-linuxaudit
+    pentest-toolkit-maqcheck
+    pentest-toolkit-middlewareexposure
+    pentest-toolkit-nacaudit
+    pentest-toolkit-nameresaudit
+    pentest-toolkit-nfsaudit
+    pentest-toolkit-ntpaudit
+    pentest-toolkit-panelhunter
+    pentest-toolkit-pentestrunner
+    pentest-toolkit-portprobe
+    pentest-toolkit-pre2kaudit
+    pentest-toolkit-printeraudit
+    pentest-toolkit-rdpaudit
+    pentest-toolkit-relaysurface
+    pentest-toolkit-remoteaccessaudit
+    pentest-toolkit-rogueapdetect
+    pentest-toolkit-rpcmap
+    pentest-toolkit-sccmaudit
+    pentest-toolkit-segmentcheck
+    pentest-toolkit-sharesecrets
+    pentest-toolkit-smbaudit
+    pentest-toolkit-smbvulncheck
+    pentest-toolkit-smtpaudit
+    pentest-toolkit-snmpaudit
+    pentest-toolkit-sshaudit
+    pentest-toolkit-storageaudit
+    pentest-toolkit-subdomainhunt
+    pentest-toolkit-takeovercheck
+    pentest-toolkit-tlsaudit
+    pentest-toolkit-trustaudit
+    pentest-toolkit-urlharvest
+    pentest-toolkit-userenum
+    pentest-toolkit-versionhunter
+    pentest-toolkit-virtaudit
+    pentest-toolkit-voipaudit
+    pentest-toolkit-webinventory
+    pentest-toolkit-webposture
+    pentest-toolkit-wifiattackdetect
+    pentest-toolkit-wifibaseline
+    pentest-toolkit-wificrypto
+    pentest-toolkit-wifimap
+    pentest-toolkit-wifipolicy
+    pentest-toolkit-wifisurvey
+    pentest-toolkit-wifitimeline
+    pentest-toolkit-winrmaudit
+    pentest-toolkit-wlanprofileaudit
+    pentest-toolkit-wpadcheck
+    pentest-toolkit-wpsaudit
+    pentest-toolkit-wsusaudit
+    pentest-toolkit-zerologoncheck
+    ;
+
   pfzy = callPackage ../development/python-modules/pfzy { };
 
   pg8000 = callPackage ../development/python-modules/pg8000 { };
