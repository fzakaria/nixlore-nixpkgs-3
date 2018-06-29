From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.1 -> 2.3.2
Date: Fri, 29 Jun 2018 16:25:56 +0000
Message-ID: <42779.c401405376@nixpkgs.nixlore.dev>
In-Reply-To: <42779@nixpkgs.nixlore.dev>
References: <42779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42779#issuecomment-401405376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42779&attempt_id=0042e2bf-f751-4ae7-87fb-980a9e5d8520)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/lib/dovecot/lib20_mail_log_plugin.so
shrinking /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/lib/dovecot/lib20_expire_plugin.so
shrinking /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/sbin/dovecot
gzipping man pages under /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/lib  /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/libexec  /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/bin  /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/sbin
patching script interpreter paths in /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2
/nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2...
moving /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/sbin/* to /nix/store/yvc4mfld846x22nggxsafh3xqqpczb7j-dovecot-2.3.2/bin
```
