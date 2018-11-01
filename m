From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Thu, 01 Nov 2018 17:47:41 +0000
Message-ID: <49595.c435125346@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435125346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49595&attempt_id=bd296777-89c8-4c44-b637-cf53d8f520de)

Attempted: circleci-cli, gh-ost, saml2aws, wuzz

Partial log (click to expand)
```
shrinking /nix/store/dmdwx6lnvb8v34xwfglg8az8ap53nn2n-gh-ost-1.0.36-bin/bin/gh-ost
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dmdwx6lnvb8v34xwfglg8az8ap53nn2n-gh-ost-1.0.36-bin/bin
patching script interpreter paths in /nix/store/dmdwx6lnvb8v34xwfglg8az8ap53nn2n-gh-ost-1.0.36-bin
checking for references to /build in /nix/store/dmdwx6lnvb8v34xwfglg8az8ap53nn2n-gh-ost-1.0.36-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/5ydi03743j0qw0rrxxkib87bi741fl5h-circleci-cli-0.1.3887-bin
/nix/store/dmdwx6lnvb8v34xwfglg8az8ap53nn2n-gh-ost-1.0.36-bin
/nix/store/slkjz35iia23ln5p9q3c806dwhbzn7m4-saml2aws-2.6.1-bin
/nix/store/5lg3x2dwvli1x291gwzz137qjhpnpz0y-wuzz-0.2.0-bin
```
