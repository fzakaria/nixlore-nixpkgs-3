From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupdate: 10 -> 12
Date: Wed, 08 Aug 2018 11:34:31 +0000
Message-ID: <44710.c411375465@nixpkgs.nixlore.dev>
In-Reply-To: <44710@nixpkgs.nixlore.dev>
References: <44710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44710#issuecomment-411375465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44710&attempt_id=2928c592-2cc4-44ef-8754-9ad6e6526110)

Attempted: fwupdate

Partial log (click to expand)
```
shrinking /nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12/lib/libfwup.so.1.12
shrinking /nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12/bin/fwupdate
gzipping man pages under /nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12/lib  /nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12/bin
patching script interpreter paths in /nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12
/nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12/lib/fwupdate/cleanup: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12/share/bash-completion/completions/fwupdate: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12...
/nix/store/kbji4anwa1f7nhz2p97ypxqnkf2f9ryy-fwupdate-12
```
