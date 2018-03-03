From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.0 -> 2.3.0.1
Date: Sat, 03 Mar 2018 11:29:40 +0000
Message-ID: <36243.c370140482@nixpkgs.nixlore.dev>
In-Reply-To: <36243@nixpkgs.nixlore.dev>
References: <36243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36243#issuecomment-370140482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36243&attempt_id=2879310b-a15c-4e52-bd9e-480115d8f4a7)

Partial log (click to expand)
```
shrinking /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/lib/dovecot/lib20_mailbox_alias_plugin.so
shrinking /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/lib/dovecot/lib10_last_login_plugin.so
gzipping man pages under /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/lib  /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/libexec  /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/bin  /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/sbin 
patching script interpreter paths in /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1
/nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-dovecot-2.3.0.1.drv-0 in /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1...
moving /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/sbin/* to /nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1/bin
/nix/store/nsz80jmyn2v77f8nqqaxrml0cp6wd8nl-dovecot-2.3.0.1
```
