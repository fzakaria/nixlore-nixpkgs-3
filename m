From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 3.1.6 -> 4.0.1
Date: Fri, 09 Mar 2018 09:53:22 +0000
Message-ID: <36620.c371766377@nixpkgs.nixlore.dev>
In-Reply-To: <36620@nixpkgs.nixlore.dev>
References: <36620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36620#issuecomment-371766377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36620&attempt_id=5a67696c-8ed7-4af8-acb0-36a233e50f43)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fhdafzxl0mbh3l9jv4faac26zlhx5j84-mpfr-4.0.1/lib
patching script interpreter paths in /nix/store/fhdafzxl0mbh3l9jv4faac26zlhx5j84-mpfr-4.0.1
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qda70vlmy7j6j3z9gm9zngjfn73px4bz-mpfr-4.0.1-dev/lib
patching script interpreter paths in /nix/store/qda70vlmy7j6j3z9gm9zngjfn73px4bz-mpfr-4.0.1-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/d2w1p4abw4kyqpgsp144ac2h6m9f4ql9-mpfr-4.0.1-doc
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8jb1mrxpn7q97s7i4ljjcwanin7cl92d-mpfr-4.0.1-info
/nix/store/fhdafzxl0mbh3l9jv4faac26zlhx5j84-mpfr-4.0.1
```
