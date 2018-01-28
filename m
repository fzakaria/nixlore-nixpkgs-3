From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aliases: remove `added` comments
Date: Sun, 28 Jan 2018 06:13:59 +0000
Message-ID: <34348.patch.124fd5f82f5a@nixpkgs.nixlore.dev>
In-Reply-To: <34348@nixpkgs.nixlore.dev>
References: <34348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34348/commits/124fd5f82f5a1b2d68d4f918342428c7692ec3dd
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git history provides the same information via `git blame`,
so remove the unnecessary comments.
---
 pkgs/top-level/aliases.nix | 302 ++++++++++++++++++-------------------
 1 file changed, 151 insertions(+), 151 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ef49fceab721..4239bb651fc3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -24,169 +24,169 @@ in
   ### Deprecated aliases - for backward compatibility
 
 mapAliases (rec {
-  accounts-qt = libsForQt5.accounts-qt;  # added 2015-12-19
-  adobeReader = adobe-reader; # added 2013-11-04
-  aircrackng = aircrack-ng; # added 2016-01-14
-  ammonite-repl = ammonite; # added 2017-05-02
-  arduino_core = arduino-core;  # added 2015-02-04
-  asciidocFull = asciidoc-full;  # added 2014-06-22
-  bar = lemonbar;  # added 2015-01-16
-  bar-xft = lemonbar-xft;  # added 2015-01-16
-  bashCompletion = bash-completion; # Added 2016-09-28
-  bridge_utils = bridge-utils;  # added 2015-02-20
-  btrfsProgs = btrfs-progs; # added 2016-01-03
-  bundler_HEAD = bundler; # added 2015-11-15
-  checkbashism = checkbashisms; # added 2016-08-16
-  cifs_utils = cifs-utils; # added 2016-08
-  clangAnalyzer = clang-analyzer;  # added 2015-02-20
-  clawsMail = claws-mail; # added 2016-04-29
-  conkerorWrapper = conkeror; # added 2015-01
-  cool-old-term = cool-retro-term; # added 2015-01-31
-  cupsBjnp = cups-bjnp; # added 2016-01-02
-  cups_filters = cups-filters; # added 2016-08
-  cv = progress; # added 2015-09-06
-  debian_devscripts = debian-devscripts; # added 2016-03-23
-  digikam5 = digikam; # added 2017-02-18
-  double_conversion = double-conversion; # 2017-11-22
-  dwarf_fortress = dwarf-fortress; # added 2016-01-23
-  dwbWrapper = dwb; # added 2015-01
-  enblendenfuse = enblend-enfuse; # 2015-09-30
-  exfat-utils = exfat;                  # 2015-09-11
-  firefox-esr-wrapper = firefox-esr;  # 2016-01
-  firefox-wrapper = firefox;          # 2016-01
-  firefoxWrapper = firefox;           # 2015-09
-  foomatic_filters = foomatic-filters;  # 2016-08
-  fuse_exfat = exfat;                   # 2015-09-11
-  gettextWithExpat = gettext; # 2016-02-19
-  gdb-multitarget = gdb; # added 2017-11-13
-  git-hub = gitAndTools.git-hub; # added 2016-04-29
-  go-pup = pup; # added 2017-12-19
-  googleAuthenticator = google-authenticator; # added 2016-10-16
-  grantlee5 = libsForQt5.grantlee;  # added 2015-12-19
-  gst_ffmpeg = gst-ffmpeg;  # added 2017-02
-  gst_plugins_base = gst-plugins-base;  # added 2017-02
-  gst_plugins_good = gst-plugins-good;  # added 2017-02
-  gst_plugins_bad = gst-plugins-bad;  # added 2017-02
-  gst_plugins_ugly = gst-plugins-ugly;  # added 2017-02
-  gst_python = gst-python;  # added 2017-02
-  guileCairo = guile-cairo; # added 2017-09-24
-  guileGnome = guile-gnome; # added 2017-09-24
-  guile_lib = guile-lib; # added 2017-09-24
-  guileLint = guile-lint; # added 2017-09-27
-  guile_ncurses = guile-ncurses; # added 2017-09-24
-  gupnptools = gupnp-tools;  # added 2015-12-19
-  gnustep-make = gnustep.make; # added 2016-7-6
-  htmlTidy = html-tidy;  # added 2014-12-06
-  iana_etc = iana-etc;  # added 2017-03-08
-  idea = jetbrains; # added 2017-04-03
+  accounts-qt = libsForQt5.accounts-qt;
+  adobeReader = adobe-reader;
+  aircrackng = aircrack-ng;
+  ammonite-repl = ammonite;
+  arduino_core = arduino-core;
+  asciidocFull = asciidoc-full;
+  bar = lemonbar;
+  bar-xft = lemonbar-xft;
+  bashCompletion = bash-completion;
+  bridge_utils = bridge-utils;
+  btrfsProgs = btrfs-progs;
+  bundler_HEAD = bundler;
+  checkbashism = checkbashisms;
+  cifs_utils = cifs-utils;
+  clangAnalyzer = clang-analyzer;
+  clawsMail = claws-mail;
+  conkerorWrapper = conkeror;
+  cool-old-term = cool-retro-term;
+  cupsBjnp = cups-bjnp;
+  cups_filters = cups-filters;
+  cv = progress;
+  debian_devscripts = debian-devscripts;
+  digikam5 = digikam;
+  double_conversion = double-conversion;
+  dwarf_fortress = dwarf-fortress;
+  dwbWrapper = dwb;
+  enblendenfuse = enblend-enfuse;
+  exfat-utils = exfat;
+  firefox-esr-wrapper = firefox-esr;
+  firefox-wrapper = firefox;
+  firefoxWrapper = firefox;
+  foomatic_filters = foomatic-filters;
+  fuse_exfat = exfat;
+  gettextWithExpat = gettext;
+  gdb-multitarget = gdb;
+  git-hub = gitAndTools.git-hub;
+  go-pup = pup;
+  googleAuthenticator = google-authenticator;
+  grantlee5 = libsForQt5.grantlee;
+  gst_ffmpeg = gst-ffmpeg;
+  gst_plugins_base = gst-plugins-base;
+  gst_plugins_good = gst-plugins-good;
+  gst_plugins_bad = gst-plugins-bad;
+  gst_plugins_ugly = gst-plugins-ugly;
+  gst_python = gst-python;
+  guileCairo = guile-cairo;
+  guileGnome = guile-gnome;
+  guile_lib = guile-lib;
+  guileLint = guile-lint;
+  guile_ncurses = guile-ncurses;
+  gupnptools = gupnp-tools;
+  gnustep-make = gnustep.make;
+  htmlTidy = html-tidy;
+  iana_etc = iana-etc;
+  idea = jetbrains;
   inotifyTools = inotify-tools;
-  joseki = apache-jena-fuseki; # added 2016-02-28
-  jquery_ui = jquery-ui;  # added 2014-09-07
-  kdiff3-qt5 = kdiff3; # added 2017-02-18
-  keepassx2-http = keepassx-reboot; # added 2016-10-17
-  keepassx-reboot = keepassx-community; # added 2017-02-01
-  keepassx-community = keepassxc; # added 2017-11
-  keybase-go = keybase;  # added 2016-08-24
-  krename-qt5 = krename; # added 2017-02-18
-  letsencrypt = certbot; # added 2016-05-16
-  libdbusmenu_qt5 = libsForQt5.libdbusmenu;  # added 2015-12-19
-  libcap_manpages = libcap.doc; # added 2016-04-29
-  libcap_pam = if stdenv.isLinux then libcap.pam else null; # added 2016-04-29
-  libcap_progs = libcap.out; # added 2016-04-29
-  libgumbo = gumbo; # added 2018-01-21
-  libjson_rpc_cpp = libjson-rpc-cpp; # added 2017-02-28
-  libmysql = mysql.connector-c; # added # 2017-12-28, this was a misnomer refering to libmysqlclient
-  libtidy = html-tidy;  # added 2014-12-21
-  links = links2; # added 2016-01-31
-  lttngTools = lttng-tools;  # added 2014-07-31
-  lttngUst = lttng-ust;  # added 2014-07-31
-  lua5_sec = luaPackages.luasec; # added 2017-05-02
-  lua5_1_sockets = lua51Packages.luasocket; # added 2017-05-02
-  lua5_expat = luaPackages.luaexpat; # added 2017-05-02
-  m3d-linux = m33-linux; # added 2016-08-13
-  manpages = man-pages; # added 2015-12-06
-  man_db = man-db; # added 2016-05
-  midoriWrapper = midori; # added 2015-01
-  minc_tools = minc-tools; # 2017-12
-  mlt-qt5 = libsForQt5.mlt;  # added 2015-12-19
-  module_init_tools = kmod; # added 2016-04-22
-  mssys = ms-sys; # added 2015-12-13
-  multipath_tools = multipath-tools;  # added 2016-01-21
-  mupen64plus1_5 = mupen64plus; # added 2016-02-12
-  mysqlWorkbench = mysql-workbench; # added 2017-01-19
-  ncat = nmap;  # added 2016-01-26
-  nmap_graphical = nmap-graphical;  # added 2017-01-19
-  nfsUtils = nfs-utils;  # added 2014-12-06
-  opencl-icd = ocl-icd; # added 2017-01-20
-  owncloudclient = owncloud-client;  # added 2016-08
-  pgp-tools = signing-party; # added 2017-03-26
-  pidgin-with-plugins = pidgin; # added 2016-06
-  pidginlatexSF = pidgin-latex; # added 2014-11-02
-  pidginlatex = pidgin-latex; # added 2018-01-08
-  pidginmsnpecan = pidgin-msn-pecan; # added 2018-01-08
-  pidginotr = pidgin-otr; # added 2018-01-08
-  pidginosd = pidgin-osd; # added 2018-01-08
-  pidginsipe = pidgin-sipe; # added 2018-01-08
-  pidginwindowmerge = pidgin-window-merge; # added 2018-01-08
-  postage = pgmanage; # added 2017-11-03
-  poppler_qt5 = libsForQt5.poppler;  # added 2015-12-19
-  PPSSPP = ppsspp; # added 2017-10-01
-  prometheus-statsd-bridge = prometheus-statsd-exporter;  # added 2017-08-27
-  qca-qt5 = libsForQt5.qca-qt5;  # added 2015-12-19
-  QmidiNet = qmidinet;  # added 2016-05-22
-  qt_gstreamer = qt-gstreamer;  # added 2017-02
-  qt_gstreamer1 = qt-gstreamer1;  # added 2017-02
-  quake3game = ioquake3; # added 2016-01-14
-  qwt6 = libsForQt5.qwt;  # added 2015-12-19
-  rdiff_backup = rdiff-backup;  # added 2014-11-23
-  rdmd = dtools;  # added 2017-08-19
-  robomongo = robo3t; #added 2017-09-28
-  rssglx = rss-glx; #added 2015-03-25
+  joseki = apache-jena-fuseki;
+  jquery_ui = jquery-ui;
+  kdiff3-qt5 = kdiff3;
+  keepassx2-http = keepassx-reboot;
+  keepassx-reboot = keepassx-community;
+  keepassx-community = keepassxc;
+  keybase-go = keybase;
+  krename-qt5 = krename;
+  letsencrypt = certbot;
+  libdbusmenu_qt5 = libsForQt5.libdbusmenu;
+  libcap_manpages = libcap.doc;
+  libcap_pam = if stdenv.isLinux then libcap.pam else null;
+  libcap_progs = libcap.out;
+  libgumbo = gumbo;
+  libjson_rpc_cpp = libjson-rpc-cpp;
+  libmysql = mysql.connector-c;
+  libtidy = html-tidy;
+  links = links2;
+  lttngTools = lttng-tools;
+  lttngUst = lttng-ust;
+  lua5_sec = luaPackages.luasec;
+  lua5_1_sockets = lua51Packages.luasocket;
+  lua5_expat = luaPackages.luaexpat;
+  m3d-linux = m33-linux;
+  manpages = man-pages;
+  man_db = man-db;
+  midoriWrapper = midori;
+  minc_tools = minc-tools;
+  mlt-qt5 = libsForQt5.mlt;
+  module_init_tools = kmod;
+  mssys = ms-sys;
+  multipath_tools = multipath-tools;
+  mupen64plus1_5 = mupen64plus;
+  mysqlWorkbench = mysql-workbench;
+  ncat = nmap;
+  nmap_graphical = nmap-graphical;
+  nfsUtils = nfs-utils;
+  opencl-icd = ocl-icd;
+  owncloudclient = owncloud-client;
+  pgp-tools = signing-party;
+  pidgin-with-plugins = pidgin;
+  pidginlatexSF = pidgin-latex;
+  pidginlatex = pidgin-latex;
+  pidginmsnpecan = pidgin-msn-pecan;
+  pidginotr = pidgin-otr;
+  pidginosd = pidgin-osd;
+  pidginsipe = pidgin-sipe;
+  pidginwindowmerge = pidgin-window-merge;
+  postage = pgmanage;
+  poppler_qt5 = libsForQt5.poppler;
+  PPSSPP = ppsspp;
+  prometheus-statsd-bridge = prometheus-statsd-exporter;
+  qca-qt5 = libsForQt5.qca-qt5;
+  QmidiNet = qmidinet;
+  qt_gstreamer = qt-gstreamer;
+  qt_gstreamer1 = qt-gstreamer1;
+  quake3game = ioquake3;
+  qwt6 = libsForQt5.qwt;
+  rdiff_backup = rdiff-backup;
+  rdmd = dtools;
+  robomongo = robo3t;
+  rssglx = rss-glx;
   rubygems = throw "deprecated 2016-03-02: rubygems is now bundled with ruby";
-  rxvt_unicode_with-plugins = rxvt_unicode-with-plugins; # added 2015-04-02
-  samsungUnifiedLinuxDriver = samsung-unified-linux-driver; # added 2016-01-25
-  saneBackends = sane-backends; # added 2016-01-02
-  saneBackendsGit = sane-backends-git; # added 2016-01-02
-  saneFrontends = sane-frontends; # added 2016-01-02
-  scim = sc-im; # added 2016-01-22
-  skrooge2 = skrooge; # added 2017-02-18
-  skype = skypeforlinux; # added 2017-07-27
-  spaceOrbit = space-orbit; # addewd 2016-05-23
-  speedtest_cli = speedtest-cli;  # added 2015-02-17
-  sqliteInteractive = sqlite-interactive;  # added 2014-12-06
-  sshfs = sshfs-fuse; # added 2017-08-14
-  sshfsFuse = sshfs-fuse; # added 2016-09
-  surf-webkit2 = surf; # added 2017-04-02
-  system_config_printer = system-config-printer;  # added 2016-01-03
-  telepathy_qt5 = libsForQt5.telepathy;  # added 2015-12-19
-  tftp_hpa = tftp-hpa; # added 2015-04-03
-  transmission_gtk = transmission-gtk; # added 2018-01-06
-  transmission_remote_gtk = transmission-remote-gtk; # added 2018-01-06
-  ucsFonts = ucs-fonts; # added 2016-07-15
-  ultrastardx-beta = ultrastardx; # added 2017-08-12
-  usb_modeswitch = usb-modeswitch; # added 2016-05-10
-  vimbWrapper = vimb; # added 2015-01
-  vimprobable2Wrapper = vimprobable2; # added 2015-01
-  virtviewer = virt-viewer; # added 2015-12-24
-  vorbisTools = vorbis-tools; # added 2016-01-26
-  winusb = woeusb; # added 2017-12-22
-  x11 = xlibsWrapper; # added 2015-09
-  xf86_video_nouveau = xorg.xf86videonouveau; # added 2015-09
-  xlibs = xorg; # added 2015-09
-  youtubeDL = youtube-dl;  # added 2014-10-26
+  rxvt_unicode_with-plugins = rxvt_unicode-with-plugins;
+  samsungUnifiedLinuxDriver = samsung-unified-linux-driver;
+  saneBackends = sane-backends;
+  saneBackendsGit = sane-backends-git;
+  saneFrontends = sane-frontends;
+  scim = sc-im;
+  skrooge2 = skrooge;
+  skype = skypeforlinux;
+  spaceOrbit = space-orbit;
+  speedtest_cli = speedtest-cli;
+  sqliteInteractive = sqlite-interactive;
+  sshfs = sshfs-fuse;
+  sshfsFuse = sshfs-fuse;
+  surf-webkit2 = surf;
+  system_config_printer = system-config-printer;
+  telepathy_qt5 = libsForQt5.telepathy;
+  tftp_hpa = tftp-hpa;
+  transmission_gtk = transmission-gtk;
+  transmission_remote_gtk = transmission-remote-gtk;
+  ucsFonts = ucs-fonts;
+  ultrastardx-beta = ultrastardx;
+  usb_modeswitch = usb-modeswitch;
+  vimbWrapper = vimb;
+  vimprobable2Wrapper = vimprobable2;
+  virtviewer = virt-viewer;
+  vorbisTools = vorbis-tools;
+  winusb = woeusb;
+  x11 = xlibsWrapper;
+  xf86_video_nouveau = xorg.xf86videonouveau;
+  xlibs = xorg;
+  youtubeDL = youtube-dl;
+
 
-  # added 2017-05-27
   wineMinimal = winePackages.minimal;
   wineFull = winePackages.full;
   wineStable = winePackages.stable;
   wineUnstable = winePackages.unstable;
 
-  inherit (ocaml-ng) # added 2016-09-14
+  inherit (ocaml-ng)
     ocamlPackages_3_10_0 ocamlPackages_3_11_2 ocamlPackages_3_12_1
     ocamlPackages_4_00_1 ocamlPackages_4_01_0 ocamlPackages_4_02
     ocamlPackages_4_03
     ocamlPackages_latest;
-} // (with ocaml-ng; { # added 2016-09-14
+} // (with ocaml-ng; {
   ocaml_3_08_0 = ocamlPackages_3_08_0.ocaml;
   ocaml_3_10_0 = ocamlPackages_3_10_0.ocaml;
   ocaml_3_11_2 = ocamlPackages_3_11_2.ocaml;
