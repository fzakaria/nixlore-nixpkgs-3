From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: 0.14.15 -> 0.14.21
Date: Tue, 26 Jun 2018 19:35:36 +0000
Message-ID: <42626.c400436206@nixpkgs.nixlore.dev>
In-Reply-To: <42626@nixpkgs.nixlore.dev>
References: <42626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42626#issuecomment-400436206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42626&attempt_id=f439cbe7-97b8-4f0e-bef4-81ba27150b7b)

Attempted: albert

Partial log (click to expand)
```
shrinking /nix/store/kqqk7xf9qfks2867i7khgk15mbgcnzag-albert-0.14.21/libs/albert/libxdg.so
shrinking /nix/store/kqqk7xf9qfks2867i7khgk15mbgcnzag-albert-0.14.21/libs/albert/libalbertcore.so
shrinking /nix/store/kqqk7xf9qfks2867i7khgk15mbgcnzag-albert-0.14.21/bin/.albert-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kqqk7xf9qfks2867i7khgk15mbgcnzag-albert-0.14.21/bin
patching script interpreter paths in /nix/store/kqqk7xf9qfks2867i7khgk15mbgcnzag-albert-0.14.21
checking for references to /build in /nix/store/kqqk7xf9qfks2867i7khgk15mbgcnzag-albert-0.14.21...
postPatchMkspecs
postPatchMkspecs
/nix/store/kqqk7xf9qfks2867i7khgk15mbgcnzag-albert-0.14.21
```
