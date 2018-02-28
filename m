From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 1.6.5 -> 1.6.6
Date: Wed, 28 Feb 2018 18:33:35 +0000
Message-ID: <36003.c369337153@nixpkgs.nixlore.dev>
In-Reply-To: <36003@nixpkgs.nixlore.dev>
References: <36003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36003#issuecomment-369337153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36003&attempt_id=a33babcc-a787-4e9e-b8a4-642f86404d5f)

Partial log (click to expand)
```
shrinking /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6/bin/rspamadm
shrinking /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6/bin/rspamc
shrinking /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6/bin/rspamd
gzipping man pages under /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6/lib  /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6/bin
patching script interpreter paths in /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6
/nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6...
/nix/store/z6wy5nma5rp08s8s5g30i19zn015m28p-rspamd-1.6.6
```
