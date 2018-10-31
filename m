From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.6.1 -> 2.10.0
Date: Wed, 31 Oct 2018 18:05:38 +0000
Message-ID: <49538.c434790326@nixpkgs.nixlore.dev>
In-Reply-To: <49538@nixpkgs.nixlore.dev>
References: <49538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49538#issuecomment-434790326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49538&attempt_id=b3fd64fc-7b8f-4bc4-b415-217b8d9f461d)

Attempted: saml2aws

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c67v0qbk9hifv14dx8d7wk7ws6qkhg2i-saml2aws-2.10.0-bin
shrinking /nix/store/c67v0qbk9hifv14dx8d7wk7ws6qkhg2i-saml2aws-2.10.0-bin/bin/saml2aws
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c67v0qbk9hifv14dx8d7wk7ws6qkhg2i-saml2aws-2.10.0-bin/bin
patching script interpreter paths in /nix/store/c67v0qbk9hifv14dx8d7wk7ws6qkhg2i-saml2aws-2.10.0-bin
checking for references to /build in /nix/store/c67v0qbk9hifv14dx8d7wk7ws6qkhg2i-saml2aws-2.10.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/c67v0qbk9hifv14dx8d7wk7ws6qkhg2i-saml2aws-2.10.0-bin
```
