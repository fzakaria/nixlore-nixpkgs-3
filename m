From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 18:06:39 +0000
Message-ID: <47023.c423279603@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423279603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=62cd7660-0b8d-42c5-bef9-06d78483efcf)

Attempted: nethack-qt, nethack-x11, nethack

Partial log (click to expand)
```
shrinking /nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1/games/lib/nethackdir/nethack
shrinking /nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1/games/lib/nethackdir/recover
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1/libexec  /nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1/bin
patching script interpreter paths in /nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1
/nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1...
/nix/store/jrxdy7y201q3lbc9wj4jhphrzmiimd1l-nethack-qt-3.6.1
/nix/store/f9ymj8c1xvckbw3x9r9vfhqz5dkxnj05-nethack-x11-3.6.1
/nix/store/4bza5j3gflbmhrcncdxcnlhpnjz18pdw-nethack-3.6.1
```
