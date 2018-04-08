From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccnet: 6.1.0 -> 6.1.7
Date: Sun, 08 Apr 2018 03:58:50 +0000
Message-ID: <38593.c379518259@nixpkgs.nixlore.dev>
In-Reply-To: <38593@nixpkgs.nixlore.dev>
References: <38593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38593#issuecomment-379518259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38593&attempt_id=71918030-8c97-4d30-b649-10f8a720650e)

Attempted: ccnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7
shrinking /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7/lib/libccnet.so.0.0.0
shrinking /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7/bin/ccnet
shrinking /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7/bin/ccnet-init
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7/lib  /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7/bin
patching script interpreter paths in /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7
checking for references to /build in /nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7...
/nix/store/pjhaffj25vr662q3xvxxqjdddny0r0rn-ccnet-6.1.7
```
