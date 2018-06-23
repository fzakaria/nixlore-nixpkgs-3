From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.2.25 -> 1.2.26
Date: Sat, 23 Jun 2018 16:16:11 +0000
Message-ID: <42439.c399690000@nixpkgs.nixlore.dev>
In-Reply-To: <42439@nixpkgs.nixlore.dev>
References: <42439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42439#issuecomment-399690000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42439&attempt_id=4ccb8235-bd9d-4701-a997-b994a69e9a24)

Attempted: xmlsec

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/51xcpmmxagrazlmfnx136yljfa8q3x0l-xmlsec-1.2.26/lib  /nix/store/51xcpmmxagrazlmfnx136yljfa8q3x0l-xmlsec-1.2.26/bin
patching script interpreter paths in /nix/store/51xcpmmxagrazlmfnx136yljfa8q3x0l-xmlsec-1.2.26
checking for references to /build in /nix/store/51xcpmmxagrazlmfnx136yljfa8q3x0l-xmlsec-1.2.26...
shrinking RPATHs of ELF executables and libraries in /nix/store/4b0yhzinqsi1jlqdxwjyxv5vdw499zgn-xmlsec-1.2.26-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4b0yhzinqsi1jlqdxwjyxv5vdw499zgn-xmlsec-1.2.26-dev/lib  /nix/store/4b0yhzinqsi1jlqdxwjyxv5vdw499zgn-xmlsec-1.2.26-dev/bin
patching script interpreter paths in /nix/store/4b0yhzinqsi1jlqdxwjyxv5vdw499zgn-xmlsec-1.2.26-dev
/nix/store/4b0yhzinqsi1jlqdxwjyxv5vdw499zgn-xmlsec-1.2.26-dev/bin/xmlsec1-config: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4b0yhzinqsi1jlqdxwjyxv5vdw499zgn-xmlsec-1.2.26-dev...
/nix/store/51xcpmmxagrazlmfnx136yljfa8q3x0l-xmlsec-1.2.26
```
