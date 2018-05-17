From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.17.0 -> 0.18.0
Date: Thu, 17 May 2018 10:19:48 +0000
Message-ID: <40650.c389818948@nixpkgs.nixlore.dev>
In-Reply-To: <40650@nixpkgs.nixlore.dev>
References: <40650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40650#issuecomment-389818948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40650&attempt_id=8bda1751-3b25-48b2-8d1d-4f3f292eaffd)

Attempted: opensc

Partial log (click to expand)
```
shrinking /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0/lib/onepin-opensc-pkcs11.so
shrinking /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0/lib/pkcs11-spy.so
shrinking /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0/lib/opensc-pkcs11.so
shrinking /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0/lib/libopensc.so.6.0.0
gzipping man pages under /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0/lib  /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0/bin
patching script interpreter paths in /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0
checking for references to /build in /nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0...
/nix/store/azb92pdyrmn8zhwpawq74i6f9iw1782q-opensc-0.18.0
```
