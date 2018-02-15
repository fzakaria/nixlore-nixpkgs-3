From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irssi: 1.1.0 -> 1.1.1
Date: Thu, 15 Feb 2018 20:34:08 +0000
Message-ID: <35018.c366053083@nixpkgs.nixlore.dev>
In-Reply-To: <35018@nixpkgs.nixlore.dev>
References: <35018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35018#issuecomment-366053083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35018&attempt_id=60cf0b6b-6fa2-44d1-8bb8-f1bd19526bdd)

Partial log (click to expand)
```
shrinking /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/lib/irssi/modules/libirc_proxy.so
shrinking /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/lib/perl5/x86_64-linux-thread-multi/auto/Irssi/TextUI/TextUI.so
shrinking /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/lib/perl5/x86_64-linux-thread-multi/auto/Irssi/Irssi.so
shrinking /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/lib/perl5/x86_64-linux-thread-multi/auto/Irssi/UI/UI.so
shrinking /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/lib/perl5/x86_64-linux-thread-multi/auto/Irssi/Irc/Irc.so
gzipping man pages under /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/lib  /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1/bin 
patching script interpreter paths in /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1
checking for references to /tmp/nix-build-irssi-1.1.1.drv-0 in /nix/store/y5s22cib903r01wy9nx86bdjd88wzx87-irssi-1.1.1...
```
