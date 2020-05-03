From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] Gnome 3.36.2
Date: Sun, 03 May 2020 16:04:45 +0000
Message-ID: <86661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86661
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

  News
>  79551b213404c88a7145a0b13e8935f232ff450c: gnome3.quadrapassel: 3.36.00 -> 3.36.02
>  	(https://ftp.gnome.org/pub/GNOME/sources/quadrapassel/3.36/quadrapassel-3.36.02.news)
>
>  	quadrapassel 3.36.2
>  	====================
>  	* Translation updates for Swedish, Czech, Ukrainian, German, French, Romanian and Friulian.
>
>  	Contributors:
>  	Anders Jonsson, Marek Černocký, Yuri Chornoivan, Wolfgang Stöggl, Charles Monzat, Daniel Șerbănescu, Fabio Tomat
>
>  	quadrapassel 3.36.0
>  	====================
>  	* Updates on the following translations: Dutch, Polish, Intalian, Croation,
>
>  	Contributors:
>  	Goran Vidovic, Milo Casagrande, Piotr Drąg, Nathan Follens
>
>
>  4ca4c4e23855f23adbf1176140ebc32ecc99d61d: gnome3.gnome-flashback: 3.36.1 -> 3.36.3
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-flashback/3.36/gnome-flashback-3.36.2.news)
>
>  	Version 3.36.2
>  	==============
>  	- Fix screensaver unlock problems. ([#46](https://gitlab.gnome.org/GNOME/gnome-flashback/issues/46))
>  	- Fix few small memory leaks.
>  	- Fix screenshot saving to clipboard. ([#50](https://gitlab.gnome.org/GNOME/gnome-flashback/issues/50))
>  	- Active desktop icon rename with F2 key. (LP:[#1875703](https://gitlab.gnome.org/GNOME/gnome-flashback/issues/1875703))
>  	- Fix creating new desktop icons. (LP:[#1875317](https://gitlab.gnome.org/GNOME/gnome-flashback/issues/1875317))
>  	- Updated translations.
>
>
>
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-flashback/3.36/gnome-flashback-3.36.3.news)
>  	Version 3.36.3
>  	==============
>  	- Fix enum type generation. ([#52](https://gitlab.gnome.org/GNOME/gnome-flashback/issues/52))
>
>
>  4e63d8b06fc63b1c97fcdfb744a6a5abe3b4b460: gnome3.iagno: 3.36.0 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/iagno/3.36/iagno-3.36.2.news)
>
>  	3.36.2 – April 24, 2020
>  	=============================
>
>  	Moslty a translations release.
>
>  	Translations updated:
>  	  French: Charles Monzat
>  	  German: Christian Kirbach
>  	  Slovenian: Matej Urbančič
>  	  Ukrainian: Yuri Chornoivan
>
>
>  baeb39fbe60b0e4068b0a9ce4e13c8492b14f12c: gnome3.gnome-tetravex: 3.36.0 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-tetravex/3.36/gnome-tetravex-3.36.2.news)
>
>  	GNOME Tetravex 3.36.2
>  	======================
>
>  	Mostly a translations release.
>
>  	Translations updated:
>  	  French: Guillaume Bernard and Charles Monzat
>  	  German: Wolfgang StÃ¶ggl
>  	  Ukrainian: Yuri Chornoivan
>
>
>  2bc0d3328a5f7026483bcbe1875cbd1e00a33b25: gnome3.gnome-taquin: 3.36.0 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-taquin/3.36/gnome-taquin-3.36.2.news)
>
>  	3.36.2 – April 24, 2020
>  	=============================
>
>  	Mostly a translations release.
>
>  	Translations updated:
>  	  German: Wolfgang Stöggl
>  	  Romanian: Daniel Șerbănescu
>  	  Ukrainian: Yuri Chornoivan
>
>
>  9cf1c2972ad07088b6280b77a1ee12ef48f83cfa: gnome3.gnome-mahjongg: 3.36.1 -> 3.36.2
>  	No file describing changes found for group in cluster with “3.36.2”
>  8b1fef089feb63de05e38f8e4bc7fca15ac3301f: gnome3.gnome-klotski: 3.36.0 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-klotski/3.36/gnome-klotski-3.36.2.news)
>
>  	3.36.2 – April 24, 2020
>  	=============================
>
>  	Mostly a translations release.
>
>  	Translations updated:
>  	  German: Wolfgang Stöggl
>  	  Romanian: Daniel Șerbănescu
>  	  Ukrainian: Yuri Chornoivan
>
>
>  9a0d5b0854538ee02f21ce83a3106c8cd1118ae8: gnome3.four-in-a-row: 3.36.0 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/four-in-a-row/3.36/four-in-a-row-3.36.2.news)
>
>  	3.36.2 - April 24, 2020
>  	=============================
>
>  	Just a translations release.
>
>  	Translations updated:
>  	  French: Charles Monzat
>  	  Spanish: Daniel Mustieles
>  	  Swedish: Anders Jonsson
>  	  Ukrainian: Yuri Chornoivan
>
>
>  cbec74d2967b044f4cbf72ef18f101204c94fbb4: gjs: 1.64.1 -> 1.64.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gjs/1.64/gjs-1.64.2.news)
>
>  	Version 1.64.2
>  	--------------
>
>  	- Closed bugs and merge requests:
>  	  * GList of int not correctly demarshalled on 64-bit big-endian [Philip
>  	    Chimento, Simon McVittie, [#309](https://gitlab.gnome.org/GNOME/gjs/issues/309), [!417](https://gitlab.gnome.org/GNOME/gjs/merge_requests/417), [!419](https://gitlab.gnome.org/GNOME/gjs/merge_requests/419)]
>  	  * Fix template use in GTK4 [Florian MÃ¼llner, [!420](https://gitlab.gnome.org/GNOME/gjs/merge_requests/420)]
>  	  * Don't crash if a callback doesn't return an expected array of values [Marco
>  	    Trevisan, [!405](https://gitlab.gnome.org/GNOME/gjs/merge_requests/405)]
>  	  * Crash passing integer to strv in constructor [Evan Welsh, [#315](https://gitlab.gnome.org/GNOME/gjs/issues/315), [!422](https://gitlab.gnome.org/GNOME/gjs/merge_requests/422)]
>  	  * Skip some tests if GTK can't be initialised [Ross Burton, [!421](https://gitlab.gnome.org/GNOME/gjs/merge_requests/421)]
>
>  	- Various backports:
>  	  * Fix gjs_log_exception() for InternalError [Philip Chimento]
>  	  * Fix signal match mechanism [Philip Chimento]
>
>  	Version 1.58.7
>  	--------------
>
>  	- Various backports:
>  	  * Don't crash if a callback doesn't return an expected array of values [Marco
>  	    Trevisan]
>  	  * GList of int not correctly demarshalled on 64-bit big-endian [Philip
>  	    Chimento, Simon McVittie]
>  	  * Crash passing integer to strv in constructor [Evan Welsh]
>  	  * Ignore format-nonliteral warning [Marco Trevisan]
>
>
>  2b9aa3adae90b0472aa9333de72300a837c77e2e: vte: 0.60.1 -> 0.60.2
>  	No file describing changes found for group in cluster with “0.60.2”
>  97f6ca3d1674bdf1ef79d6b6d20ce233ec56f297: gnome3.geary: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/geary/3.36/geary-3.36.2.news)
>
>  	Version 3.36.2
>  	--------------
>  	Released: 2020-05-03
>
>  	Enhancements included in this release:
>  	 * Client library now installed to private lib sub-directory
>  	 * Allow downstream packagers set their package's version nuber
>  	 * Numerous bug fixes and user interface improvements
>  	 * Numerous user interface translation updates
>
>  	Thanks to all who contributed code fixes and enhancements to this
>  	release:
>  	 * Daniel Kahn Gillmor
>
>  	Thanks also to all who contributed translations, for the user
>  	interface:
>  	 * Asier Sarasua Garmendia (eu)
>  	 * Dušan Kazik (sk)
>  	 * Efstathios Iosifidis (el)
>  	 * Goran Vidović (hr)
>  	 * Jordi Mas (ca)
>  	 * Yuri Chornoivan (uk)
>
>  	And for the user manual:
>  	 * Jordi Mas (ca)
>
>
>  72dd255e5cbdf1fd74b87f85d268811b100fc771: gnome3.devhelp: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/devhelp/3.36/devhelp-3.36.2.news)
>
>  	News in 3.36.2, 2020-04-25
>  	--------------------------
>  	* Fix RTL (right-to-left text locale) bug.
>  	* Translation updates.
>
>
>  9294db094a275eda68d7d68066e8546a7d81766d: simple-scan: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/simple-scan/3.36/simple-scan-3.36.2.news)
>
>  	Overview of changes in simple-scan 3.36.2
>
>  	  * Use higher bit depth on text scans.
>  	  * Fix size of first page on second scan.
>  	  * Don't interrupt scanning if the device is busy.
>  	  * Support saving files to FUSE file systems.
>  	  * Update known USB scanner IDs.
>  	  * Add initial Lexmark printers support.
>  	  * Add ADF duplex support for Brother DS-720.
>  	  * Fix setting source for Epson scanner.
>
>
>  019e91054bf80d12ac0cdada7a72af58b706b191: gnome3.nautilus: 3.36.1.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/nautilus/3.36/nautilus-3.36.2.news)
>
>  	Major changes in 3.36.2:
>  	* Prevent jump to the old scrolling position after changing location (António Fernandes)
>  	* Revert icon emblem fixes in order to prevent performance issues (António Fernandes)
>  	* Fix content type detection when opening files from remote locations (Ondrej Holy)
>
>
>  00926413067f66cea94e51a3e3b1dfb9d40891b1: gnome3.gnome-terminal: 3.36.1.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-terminal/3.36/gnome-terminal-3.36.2.changes)
>
>  	commit be754773e25f7b0f8ccfe0ed4b7e65711bcee1be
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Sat Apr 25 22:13:00 2020 +0200
>
>  	    Version 3.36.2
>
>  	 configure.ac | 2 +-
>  	 1 file changed, 1 insertion(+), 1 deletion(-)
>
>  	commit 57ea15c4bdf15247f1d403aa24fb18efe23cd8a7
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Sat Apr 25 22:03:12 2020 +0200
>
>  	    Revert "screen: Use clean env when creating new tab"
>
>  	    The patch is correct, but it exposes a deficiency in the desktop
>  	    environment in that the WM/shell's environment contains necessary
>  	    env vars (e.g. ssh-agent variables) that are missing from the
>  	    systemd --user / d-bus activation environment.  The desktop will
>  	    need to update the activation environment, but until that is done,
>  	    reverting the patch will revert gnome-terminal to the previous
>  	    behaviour of effectively using the environment of the client
>  	    of the first terminal created for all new terminals opened via
>  	    new terminal/tab/window.
>
>  	    This reverts commit 9bb94e3aab84ecc4e7733d0ee001ee50256bd273.
>
>  	    https://gitlab.gnome.org/GNOME/gnome-terminal/-/issues/253
>
>  	 src/terminal-screen.c | 11 +++++++----
>  	 1 file changed, 7 insertions(+), 4 deletions(-)
>
>  	commit 5ecb0ac8b0cf97c73b4b18ba74e5a220b420d942
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Sat Apr 25 21:59:50 2020 +0200
>
>  	    screen: Fix memdup overrun
>
>  	    The extra element was never accessed.
>
>  	    (cherry picked from commit 5ae5b48b3f71dec024cd523b28f6bd2acbc8ced6)
>
>  	 src/terminal-screen.c | 2 +-
>  	 1 file changed, 1 insertion(+), 1 deletion(-)
>
>  	commit a7ecf5c9df47d12ad2a4799219f485d087718ec3
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Sat Apr 25 21:59:50 2020 +0200
>
>  	    server: Fix refcount leak
>
>  	    Ownership of the GDBusMethodInvocation is passed to terminal_receiver_impl_exec,
>  	    and will be released by terminal_receiver_complete_exec. The extra reference
>  	    added to ExecData was leaked, causing the GUnixFDList passed from the client
>  	    (if any) also to be leaked, which meant that its file descriptors were never
>  	    closed, leading to FD exhaustion.
>
>  	    (cherry picked from commit 1554c74da520db6dff65b9dbf4eb2de82b14e76f)
>
>  	 src/terminal-gdbus.c | 2 +-
>  	 1 file changed, 1 insertion(+), 1 deletion(-)
>
>  	commit c6f72400b39525ecd22def77ec117d924cc519fa
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Thu Apr 23 23:18:08 2020 +0200
>
>  	    screen: Take a ref to the FD list
>
>  	    (cherry picked from commit dcd77201aade51bab925b8257d79766ca7acd714)
>
>  	 src/terminal-screen.c | 5 ++++-
>  	 1 file changed, 4 insertions(+), 1 deletion(-)
>
>  	commit 717f8d7dd5a1e6b4006429547b0e035e44d0a164
>  	Author: Mathieu Lovato Stumpf Guntz <psychoslave@culture-libre.org>
>  	Date:   Sun Apr 19 11:51:22 2020 +0000
>
>  	    Update Esperanto translation
>
>  	 po/eo.po | 8 +++++---
>  	 1 file changed, 5 insertions(+), 3 deletions(-)
>
>  	commit 930f14e611e438d6ea534442705b49ab343f0f4f
>  	Author: Peniel Vargas <tsuneake.kaemitsu@gmail.com>
>  	Date:   Sat Apr 18 13:54:29 2020 +0000
>
>  	    Update Japanese translation
>
>  	 po/ja.po | 63 +++++++++++++++++++++++++++++++++------------------------------
>  	 1 file changed, 33 insertions(+), 30 deletions(-)
>
>  	commit 98a71e6ffbb2aebaf4c6ae09c5db152d6c12807c
>  	Author: Kristjan SCHMIDT <kristjan.schmidt@googlemail.com>
>  	Date:   Sun Apr 12 07:29:51 2020 +0000
>
>  	    Update Esperanto translation
>
>  	 po/eo.po | 1460 ++++++++++++++++++++++++++++++++++----------------------------
>  	 1 file changed, 803 insertions(+), 657 deletions(-)
>
>  	commit 5d966ab4c56bd82a8f6f68cc8f8922bca373c346
>  	Author: Matej Urbančič <mateju@svn.gnome.org>
>  	Date:   Fri Apr 10 22:21:18 2020 +0200
>
>  	    Updated Slovenian translation
>
>  	 po/sl.po | 1452 +++++++++++++++++++++++++++++++++-----------------------------
>  	 1 file changed, 781 insertions(+), 671 deletions(-)
>
>  	commit 11f0ad63587c3a9671fe7c4c6e49356da401f2de
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Thu Apr 9 21:04:32 2020 +0200
>
>  	    client: legacy: Suppress debug message spam
>
>  	    The glib log writer API has a deficiency in that the filtering is
>  	    done in the default log writer, instead of only passing messages
>  	    that pass the filter. This is filed as glib#2087, but until that
>  	    is fixed, apply a simple log level filter to work around it.
>
>  	    Patch by Kim Nguyen <https://gitlab.gnome.org/kim.nguyen>
>
>  	    Fixes: https://gitlab.gnome.org/GNOME/gnome-terminal/-/issues/42
>  	    (cherry picked from commit f84316ec180e9b9515a0914e883a0585f6877c7e)
>
>  	 src/terminal-options.c | 27 ++++++++++++++++++++++++++-
>  	 1 file changed, 26 insertions(+), 1 deletion(-)
>
>  	commit 65372d4590986a60e6a28533350fb78bc39cbee3
>  	Author: Charles Monzat <charles.monzat@free.fr>
>  	Date:   Sun Apr 5 17:24:18 2020 +0000
>
>  	    Update French translation
>
>  	 help/fr/fr.po | 1917 ++++++++++++++++++++++++++++++---------------------------
>  	 1 file changed, 1018 insertions(+), 899 deletions(-)
>
>  	commit e52b8dcc9265756cf5681adb59adbbad277b27a3
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Sat Apr 4 18:10:10 2020 +0200
>
>  	    server: systemd: Don't kill all remaining processes in the control group
>
>  	    Use KillMode=process to only kill the main g-t-server process, not every
>  	    application that was launched by gnome-terminal (e.g. firefox via
>  	    gtk_show_uri()).
>
>  	    https://gitlab.gnome.org/GNOME/gnome-terminal/-/issues/242#note_760400
>  	    (cherry picked from commit e456d6d896ece1fa303d56f7f9375521467bde6d)
>
>  	 src/Makefile.am | 3 ++-
>  	 1 file changed, 2 insertions(+), 1 deletion(-)
>
>  	commit 96ed81405692a98eb984dea51f132762e47d7e02
>  	Author: Guillaume Bernard <associations@guillaume-bernard.fr>
>  	Date:   Wed Apr 1 15:45:28 2020 +0000
>
>  	    Update French translation
>
>  	 po/fr.po | 22 +++++++++++-----------
>  	 1 file changed, 11 insertions(+), 11 deletions(-)
>
>  	commit 4dee4102cc07d6d1c416f62a62cc9e709a318aee
>  	Author: Daniel Șerbănescu <daniel@serbanescu.dk>
>  	Date:   Wed Apr 1 01:04:37 2020 +0000
>
>  	    Update Romanian translation
>
>  	 po/ro.po | 5 +++--
>  	 1 file changed, 3 insertions(+), 2 deletions(-)
>
>  	commit f607729cdd692a64c33e5571916f55415fb0aadf
>  	Author: Yosef Or Boczko <yoseforb@gnome.org>
>  	Date:   Tue Mar 31 08:36:10 2020 +0000
>
>  	    Update Hebrew translation
>
>  	 po/he.po | 3076 ++++++++++++++++++++++++++++++++++++--------------------------
>  	 1 file changed, 1793 insertions(+), 1283 deletions(-)
>
>  	commit 80b156322fcb65999e246291769c359ecf5cc41e
>  	Author: Christian Persch <chpe@src.gnome.org>
>  	Date:   Fri Mar 27 23:51:57 2020 +0100
>
>  	    build: Post release version bump
>
>  	 configure.ac | 4 ++--
>  	 1 file changed, 2 insertions(+), 2 deletions(-)
>
>
>  125153a2c9e9581733e343927cfc3afc3b8b525b: gnome3.gnome-settings-daemon: 3.36.0 -> 3.36.1
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-settings-daemon/3.36/gnome-settings-daemon-3.36.1.news)
>
>  	==============
>  	Version 3.36.1
>  	==============
>  	- Translation updates
>  	- CI improvements
>
>  	Media-keys:
>  	- Do not consider sound feedback a reason to inhibit sound
>  	  feedback.
>
>  	Print-notification:
>  	- Fix a minor warning on shutdown
>
>  	Sharing:
>  	- Do not warn after starting/stopping nonexistent services
>
>
>  a8e592dd9f556589a27778e710df94765b67b305: gnome3.gnome-initial-setup: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-initial-setup/3.36/gnome-initial-setup-3.36.2.news)
>
>  	3.36.2
>  	------
>
>  	* Bugs fixed:
>  	 - [!82](https://gitlab.gnome.org/GNOME/gnome-initial-setup/merge_requests/82) keyboard: Nullify pointers if getting layout fails
>
>  	* Translation updates:
>  	 - Hebrew
>  	 - Kurdish, Central
>  	 - Slovak
>
>
>
>  24513d68fd101824867a8170e0b0c23da25b1954: gnome3.gnome-control-center: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-control-center/3.36/gnome-control-center-3.36.2.news)
>
>  	================
>  	Version 3.36.2
>  	================
>
>  	- Updated translations
>
>  	CI
>  	- Update Flatpak libnma, mobile-broadband-provider-info, libhandy build depends
>
>  	Applications
>  	- Fix only connected snap interfaces showing
>
>  	Background
>  	- Allow adding multiple files to backgrounds
>
>  	Printers
>  	- Add whitespace between top right buttons
>
>  	Sharing
>  	- Set label for checkbox properly
>
>  	Sound
>  	- Fix translation of "System Sounds"
>
>  	Info:
>  	- Verify data coming from switcheroo-control
>
>
>  a6882d3838ccfb4bfae30cc0a99e467e9f1e808f: gnome3.gnome-contacts: 3.36 -> 3.36.1
>  	No file describing changes found for group in cluster with “3.36.1”
>  e4fdb2bf064756d44ebd01285ce61eaa7fba2efa: evolution-data-server: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.36/evolution-data-server-3.36.2.news)
>
>  	Evolution-Data-Server 3.36.2 2020-04-24
>  	---------------------------------------
>
>  	Bug Fixes:
>  		[I#203](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/203) - Google book: Do not use progress callbacks in libgdata sync API (Milan Crha)
>  		[I#204](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/204) - GOA-configured Nextcloud account not appearing (Milan Crha)
>  		[I#206](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/206) - LDAP: Incorrectly converts SExp to LDAP query (Milan Crha)
>
>  	Miscellaneous:
>  		ESourceRegistryWatcher: The 'filter' signal listener should not be required (Milan Crha)
>
>  	Translations:
>  		Goran VidoviÄ‡ (hr)
>  		Fabio Tomat (fur)
>
>
>  988cd6ab79ec3e31a2a61a9977e696e172745702: gnome3.eog: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/eog/3.36/eog-3.36.2.news)
>
>  	Version 3.36.2
>  	--------------
>
>  	Bug fixes:
>  	 [!50](https://gitlab.gnome.org/GNOME/eog/merge_requests/50), help-overlay: Fix next/previous image shortcuts for RTL languages
>  	 [!51](https://gitlab.gnome.org/GNOME/eog/merge_requests/51), appdata: Update to release 3.36.1 (Felipe Borges)
>  	 [!55](https://gitlab.gnome.org/GNOME/eog/merge_requests/55), eog-application.c: Add new shortcut for zoom-normal action (Sabri Ünal)
>  	 [#121](https://gitlab.gnome.org/GNOME/eog/issues/121), Swipe left and swipe right action have the same description
>  	       in Keyboard Shortcuts dialog (Felix Riemann)
>  	 [#124](https://gitlab.gnome.org/GNOME/eog/issues/124), eog 3.36 cannot open HEIF files via gdk-pixbuf loader (Felix Riemann)
>
>  	New and updated translations:
>
>  	- Jordi Mas [ca]
>  	- Fabio Tomat [fur]
>  	- Yosef Or Boczko [he]
>  	- Matej Urbančič [sl]
>  	- Yuri Chornoivan [uk]
>
>  	New and updated manual translations
>
>  	- Jordi Mas [ca]
>  	- Yuri Chornoivan [uk]
>
>
>  d87ecac64a5022e88711f8be05e9c682e0a4ff1b: gnome3.dconf-editor: 3.36.0 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/dconf-editor/3.36/dconf-editor-3.36.2.news)
>
>  	dconf-editor 3.36.2
>  	=====================
>
>  	Some fixes for the now HC theme.
>
>  	Translations updated:
>  	  Latvian: Rūdolfs Mazurs
>  	  Romanian: Daniel Șerbănescu
>  	  Slovak: Peter Mráz
>  	  Ukrainian: Yuri Chornoivan
>
>
>  258274cb309575a2d9a322ffb6c2b3f465fb9db8: gnome3.polari: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/polari/3.36/polari-3.36.2.news)
>
>  	3.36.2 — “I've Seen More Meat in a Vegan Kitchen”
>  	=================================================
>  	* Fix information leak when re-using account IDs [Florian; [#132](https://gitlab.gnome.org/GNOME/polari/issues/132)]
>
>  	Contributors:
>  	  Florian Müllner
>
>  	Translators:
>  	  Cheng-Chia Tseng [zh_TW], Emin Tufan Çetin [tr]
>
>
>  71eef7dbcb53fc19d6b2354dbb6f34c866699f46: gnome3.gnome-weather: 3.36.0 -> 3.36.1
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-weather/3.36/gnome-weather-3.36.1.news)
>
>  	3.36.1
>  	======
>
>  	* Bugs fixed:
>  	  - [#95](https://gitlab.gnome.org/GNOME/gnome-weather/issues/95) Unknown temperature and cloud conditions when using autolocation (Michael Catanzaro)
>
>
>  90a1da2d615deddac7728df20477a4393056031b: gnome3.gnome-music: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-music/3.36/gnome-music-3.36.2.news)
>
>  	Overview of changes in 3.36.2
>  	=============================
>
>  	â€¢ Fix two crashers
>
>  	Bugs fixed:
>  	 Crash on playlist change check ([#382](https://gitlab.gnome.org/GNOME/gnome-music/issues/382))
>  	 Rare crash on some music files ([!701](https://gitlab.gnome.org/GNOME/gnome-music/merge_requests/701))
>
>  	Thanks to our contributors this release:
>  	 Marinus Schraal
>
>  	Translation added:
>  	 Ukranian
>
>  	Updated translations:
>  	 Hebrew
>  	 Slovak
>  	 Russian
>  	 Slovenian
>  	 Chinese (China)
>
>
>  2db8f0eef17baa26ec0652f4b780819b07c84055: gnome3.gnome-maps: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-maps/3.36/gnome-maps-3.36.2.news)
>
>  	3.36.2 - Apr 25, 2020
>  	=========================
>
>  	Changes since 3.36.1
>  	 - Don't reset query points when routing fails (e.g. no public transit provider
>  	   is available) to allow switching mode with the same query
>  	 - Fix a bug not displaying tiles south of the equator when using --local
>  	 - Allow entering DMS coordinates without comma between latitude and logitude
>  	   parts
>
>  	Added/updated/fixed translations
>  	 - Korean
>  	 - Slovenian
>  	 - Chinese (Taiwan)
>
>  	All contributors to this release
>  	Cheng-Chia Tseng <pswo10680@gmail.com>
>  	Jeeyong Um <conr2d@gmail.com>
>  	Marcus Lundblad <ml@update.uu.se>
>  	Matej Urbančič <mateju@svn.gnome.org>
>
>
>  70439110278633be833cffcb0b96e98cd09d7222: gnome3.gnome-getting-started-docs: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-getting-started-docs/3.36/gnome-getting-started-docs-3.36.2.news)
>
>  	==============
>  	Version 3.36.2
>  	==============
>
>  	* Updated translations:
>  	  fa        (Danial Behzadi)
>  	  id        (Andika Triwidada)
>  	  uk        (Yuri Chornoivan)
>
>
>  8a76bc3acd9855667c11bc825665154e6fec732f: gnome3.gnome-calendar: 3.36.0 -> 3.36.1
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-calendar/3.36/gnome-calendar-3.36.1.news)
>
>  	Major changes in 3.36.1:
>  	* Introduce a new engine
>  	* Fix a lot of bugs
>  	* Support webcal:// URLs
>  	* Updated translations
>
>
>  f75a116fc83baefee7d12a876e4968f605ad4e9e: gnome3.gnome-boxes: 3.36.2 -> 3.36.3
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-boxes/3.36/gnome-boxes-3.36.3.news)
>
>  	3.36.3 - Apr 20, 2020
>  	=====================
>
>  	Changes since 3.36.2
>
>  	  - Set the "No KVM Infobar" visibility correctly
>  	  - Build FreeRDP with OPENH264=ON on Flatpak
>  	  - Only store auth credentials when connection succeeds
>  	  - Fix authentication dialog not popping up for retrials
>  	  - Apply disk size changes in the VM creation assistant
>  	  - Don't recreate GraphicsSpice device on startup
>  	  - Added/updated/fixed translations:
>  	    - Chinese (Taiwan)
>  	    - Japanese
>  	    - Italian
>  	    - Indonesian
>
>  	All contributors to this release:
>
>  	Cheng-Chia Tseng <pswo10680@gmail.com>
>  	Federico Bruni <fede@inventati.org>
>  	Felipe Borges <felipeborges@gnome.org>
>  	Kukuh Syafaat <kukuhsyafaat@gnome.org>
>  	Manuel Wassermann <manuel.wassermann97@gmail.com>
>  	Ryuta Fujii <translation@sicklylife.jp>
>
>
>  12d42046443ba4a59ae0b25832cb84664ab403c4: gnome3.gedit: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gedit/3.36/gedit-3.36.2.news)
>
>  	News in 3.36.2, 2020-04-25
>  	--------------------------
>  	* Misc bug fixes.
>  	* Translation updates.
>
>
>  4d5f2f991d1c4c99203360271d1caf56f53c18a1: gnome3.evolution: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/evolution/3.36/evolution-3.36.2.news)
>
>  	Evolution 3.36.2 2020-04-24
>  	---------------------------
>
>  	Bug Fixes:
>  		[I#870](https://gitlab.gnome.org/GNOME/evolution/issues/870) - e-day-view: Add a gap between adjacent events (Milan Crha)
>
>  	Miscellaneous:
>  		e-shell: Should retry source authenticate after successful trust prompt (Milan Crha)
>  		em-formatter: Remove unneeded attachment-expander button's 'data' attribute (Milan Crha)
>  		Calendar: Correct management of ECalComponentDateTime structures (Milan Crha)
>  		itip-formatter: Eventually linkify Location field (Milan Crha)
>  		EActivityBar: Unset timeout_id without recursive call to g_source_remove() (Milan Crha)
>  		external-editor: Fix a memory leak (Milan Crha)
>  		Flatpak: Switch to 3.36 runtime and change the build order (Milan Crha)
>
>  	Translations:
>  		Yuri Chornoivan (uk)
>  		Goran VidoviÄ‡ (hr)
>  		Anders Jonsson (sv)
>  		Jordi Mas (ca)
>
>
>  23f875a43fe86d0723a7a3720b77a296cd1c5ba1: gnome3.accerciser: 3.36.1 -> 3.36.2
>  	Unable to recognize updated package.
>  3c826679886ca3ff4f03ec2d4ea9556cf88ac07c: gnome-user-docs: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/gnome-user-docs/3.36/gnome-user-docs-3.36.2.news)
>
>  	3.36.2
>  	======
>
>  	* Updates to GNOME Help (Andre Klapper)
>  	* Updates to System Admin Guide (Ondrej Holy)
>  	* Updated translations:
>  	  ca        (Jordi Mas)
>  	  de        (Andre Klapper)
>  	  es        (Andre Klapper)
>  	  fa        (Arash Mousavi, Danial Behzadi)
>  	  fi        (Jiri Grönroos)
>  	  id        (Andika Triwidada)
>  	  pl        (Piotr Drąg)
>
>
>  34e24f5c5f2064130c17966a4ed4b1ae5d15825d: orca: 3.36.1 -> 3.36.2
>  	(https://ftp.gnome.org/pub/GNOME/sources/orca/3.36/orca-3.36.2.news)
>
>  	3.36.2 - 23 April 2020
>
>  	Chromium:
>
>  	 * Fix chattiness issue resulting from failing to consider the prior
>  	   object when generating labelOrName
>
>  	 * Improve responsiveness of text selection in large objects
>
>  	 * Prevent double-speaking of ARIA combobox value
>
>  	 * Don't speak child position for popup menus (it's always 1 of 1)
>
>  	Web:
>
>  	 * Fix bug causing us to present stale value information for ARIA
>  	   range widgets
>
>  	 * Don't present load completed or page summary information if we are
>  	   in focus mode for a valid object
>
>  	 * Don't present loading message from pages which have no URI (fixes
>  	   some chattiness when launching Firefox)
>
>  	 * Work harder to find presentable text for ARIA alert role
>
>  	 * Don't iterate through all children of very complex SVGs (improves
>  	   performance)
>
>  	 * Only present comment role when first entering the comment (chattiness)
>
>  	 * Fix bug causing us to not present text which is directly inside a
>  	   scroll pane
>
>  	 * Fix bug causing us to present stale information in rich-text editors
>
>  	Mouse Review:
>
>  	 * Fix mouse review on some web elements after scrolling
>
>  	General:
>
>  	 * Don't present position in list for comboboxes which lack children
>
>  	 * Fix bug causing us to not present changes in already-focused terminal
>  	   when Orca is launched
>
>  	 * Improve presentation of status bar labels
>
>  	 * Fix bug causing us to not echo text insertions
>
>  	New and updated translations (THANKS EVERYONE!!!):
>
>  	   oc            Occitan               Quentin PAGÈS
>  	   sl            Slovenian             Matej Urbančič
>
>  	=========
>
>

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86661
base-commit: fa0849d02308ea4d0b646f6fffff07cd042ab810
