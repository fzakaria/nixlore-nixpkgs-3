From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_pigeonhole: 0.4.21 -> 0.5.0.1
Date: Wed, 31 Jan 2018 13:15:56 +0000
Message-ID: <34449.r92916243@nixpkgs.nixlore.dev>
In-Reply-To: <34449@nixpkgs.nixlore.dev>
References: <34449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34449#pullrequestreview-92916243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34449)

Partial log (click to expand)
```
shrinking /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/settings/libmanagesieve_login_settings.so
shrinking /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/settings/libmanagesieve_settings.so
shrinking /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/lib90_sieve_plugin.so
shrinking /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/lib95_imap_sieve_plugin.so
shrinking /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/doveadm/lib10_doveadm_sieve_plugin.so
gzipping man pages under /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/lib  /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/libexec  /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1/bin 
patching script interpreter paths in /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1
checking for references to /tmp/nix-build-dovecot-pigeonhole-0.5.0.1.drv-0 in /nix/store/rzckyj270ys2w56d2imwmhb3wmgmdzpn-dovecot-pigeonhole-0.5.0.1...
```
