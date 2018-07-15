From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup: 2.4.9 -> 2.4.12
Date: Sun, 15 Jul 2018 18:58:38 +0000
Message-ID: <43413.c405110712@nixpkgs.nixlore.dev>
In-Reply-To: <43413@nixpkgs.nixlore.dev>
References: <43413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43413#issuecomment-405110712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43413&attempt_id=25adc52b-117c-4b45-9222-4b23ccb8369c)

Attempted: percona-xtrabackup

Partial log (click to expand)
```
shrinking /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12/bin/xbcloud
shrinking /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12/bin/xbcrypt
shrinking /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12/lib/plugin/keyring_file.so
shrinking /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12/lib/plugin/keyring_vault.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12/lib  /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12/bin
patching script interpreter paths in /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12
/nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12/bin/xbcloud_osenv: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12...
/nix/store/h37s0xkmnmilgzi8k1rzgjs54chr2gr8-percona-xtrabackup-2.4.12
```
