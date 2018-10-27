From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loc: enable darwin build
Date: Sat, 27 Oct 2018 09:20:55 +0000
Message-ID: <49224.c433605019@nixpkgs.nixlore.dev>
In-Reply-To: <49224@nixpkgs.nixlore.dev>
References: <49224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49224#issuecomment-433605019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49224&attempt_id=09d9ea11-22fb-4b0d-9c19-e4516cb6da55)

Attempted: loc

Partial log (click to expand)
```
running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/47iclsb91rvmvcc3d5q2y8rik6i6wcsb-loc-0.4.1/bin
patching script interpreter paths in /nix/store/47iclsb91rvmvcc3d5q2y8rik6i6wcsb-loc-0.4.1
/nix/store/47iclsb91rvmvcc3d5q2y8rik6i6wcsb-loc-0.4.1
```
