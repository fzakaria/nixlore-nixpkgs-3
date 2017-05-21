From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable hydra jobs for some of the darwin only packages
Date: Sun, 21 May 2017 17:18:23 +0000
Message-ID: <25930.c302950107@nixpkgs.nixlore.dev>
In-Reply-To: <25930@nixpkgs.nixlore.dev>
References: <25930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25930#issuecomment-302950107
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this: https://github.com/NixOS/nixpkgs/compare/master...dezgeg:darwin-in-release?expand=1 ?

Adds these:
````
contacts.x86_64-darwin
darwin.CarbonHeaders.x86_64-darwin
darwin.CommonCrypto.x86_64-darwin
darwin.Csu.x86_64-darwin
darwin.DarwinTools.x86_64-darwin
darwin.IOKit.x86_64-darwin
darwin.Libc.x86_64-linux
darwin.Libc_old.x86_64-linux
darwin.Libinfo.x86_64-linux
darwin.Libm.x86_64-linux
darwin.Libnotify.x86_64-linux
darwin.Librpcsvc.x86_64-darwin
darwin.Libsystem.x86_64-darwin
darwin.Security.x86_64-linux
darwin.adv_cmds.x86_64-darwin
darwin.architecture.x86_64-darwin
darwin.basic_cmds.x86_64-darwin
darwin.bootstrap_cmds.x86_64-linux
darwin.bsdmake.x86_64-linux
darwin.copyfile.x86_64-linux
darwin.developer_cmds.x86_64-darwin
darwin.dyld.x86_64-darwin
darwin.eap8021x.x86_64-linux
darwin.file_cmds.x86_64-darwin
darwin.launchd.x86_64-linux
darwin.libauto.x86_64-linux
darwin.libclosure.x86_64-linux
darwin.libdispatch.x86_64-linux
darwin.libiconv.x86_64-linux
darwin.libobjc.x86_64-linux
darwin.libpthread.x86_64-linux
darwin.libunwind.x86_64-darwin
darwin.libutil.x86_64-darwin
darwin.locale.x86_64-darwin
darwin.mDNSResponder.x86_64-linux
darwin.maloader.x86_64-linux
darwin.network_cmds.x86_64-darwin
darwin.objc4.x86_64-linux
darwin.opencflite.x86_64-linux
darwin.osx_private_sdk.x86_64-linux
darwin.ppp.x86_64-linux
darwin.ps.x86_64-darwin
darwin.removefile.x86_64-linux
darwin.security_tool.x86_64-darwin
darwin.shell_cmds.x86_64-darwin
darwin.swift-corefoundation.x86_64-linux
darwin.xnu.x86_64-linux
emacs25Macport.x86_64-darwin
emacs25Macport_25_1.x86_64-darwin
emacsMacport.x86_64-darwin
gtk-mac-bundler.x86_64-darwin
gtk-mac-integration.x86_64-darwin
gtk-mac-integration-gtk3.x86_64-darwin
haskellPackages.hfsevents.x86_64-darwin
iterm2.x86_64-darwin
khd.x86_64-darwin
kwm.x86_64-darwin
macvim.x86_64-darwin
pinentry_mac.x86_64-darwin
qt5.qtmacextras.x86_64-darwin
qt58.qtmacextras.x86_64-darwin
quartz-wm.x86_64-darwin
reattach-to-user-namespace.x86_64-darwin
sbagen.i686-linux
sequelpro.x86_64-darwin
smlnjBootstrap.x86_64-darwin
stalin.i686-linux
sudolikeaboss.x86_64-darwin
terminal-notifier.x86_64-darwin
ubootRaspberryPi3_64bit.aarch64-linux
wxmac.x86_64-darwin
xhyve.x86_64-darwin
xquartz.x86_64-darwin
````

Sounds like some of the `Darwin.*` need meta attributes first.
