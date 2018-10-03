From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2.1 -> 2.3.3
Date: Wed, 03 Oct 2018 21:22:22 +0000
Message-ID: <47814.c426808312@nixpkgs.nixlore.dev>
In-Reply-To: <47814@nixpkgs.nixlore.dev>
References: <47814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47814#issuecomment-426808312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47814&attempt_id=f74f6698-56ac-4b9a-b1a8-8c95b6e4ffd4)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/lib/dovecot/lib20_virtual_plugin.so
shrinking /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/lib/dovecot/lib20_var_expand_crypt.so
shrinking /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/sbin/dovecot
gzipping man pages under /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/lib  /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/libexec  /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/bin  /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/sbin
patching script interpreter paths in /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3
/nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3...
moving /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/sbin/* to /nix/store/2h985lzas81j6nkvrs76w00sv7hmmkpk-dovecot-2.3.3/bin
```
