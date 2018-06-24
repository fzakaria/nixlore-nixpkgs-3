From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180512 -> 20180622
Date: Sun, 24 Jun 2018 03:41:14 +0000
Message-ID: <42479.c399726630@nixpkgs.nixlore.dev>
In-Reply-To: <42479@nixpkgs.nixlore.dev>
References: <42479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42479#issuecomment-399726630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42479&attempt_id=b02a39a0-3f44-4c17-ac96-50c6794c67f7)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/libexec  /nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/bin
patching script interpreter paths in /nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622
/nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622...
/nix/store/qkzwbcp7wxhzfm09ac8vlc97gyy9bzrw-neomutt-20180622
```
