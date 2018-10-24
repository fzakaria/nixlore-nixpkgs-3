From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.scp: 0.11.0 -> 0.12.1
Date: Wed, 24 Oct 2018 06:32:46 +0000
Message-ID: <48953.c432530189@nixpkgs.nixlore.dev>
In-Reply-To: <48953@nixpkgs.nixlore.dev>
References: <48953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48953#issuecomment-432530189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48953&attempt_id=21321b1f-f4f2-40aa-9abb-714b285060fd)

Attempted: python36Packages.scp

Partial log (click to expand)
```
Requirement already satisfied: asn1crypto>=0.21.0 in /nix/store/q9hdlf953bbb7nrjskza82xbbwy7y67n-python3.6-asn1crypto-0.24.0/lib/python3.6/site-packages (from cryptography>=1.5->paramiko->scp==0.12.1) (0.24.0)
Requirement already satisfied: pycparser in /nix/store/2gwhdxbcic1qdplkshh8z542zp1c4fng-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi>=1.4.1->pynacl>=1.0.1->paramiko->scp==0.12.1) (2.18)
Installing collected packages: scp
Successfully installed scp-0.12.1
/private/tmp/nix-build-python3.6-scp-0.12.1.drv-0/scp-0.12.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/27b3wga51vd07l6rrfligpiqsky628yh-python3.6-scp-0.12.1/lib
patching script interpreter paths in /nix/store/27b3wga51vd07l6rrfligpiqsky628yh-python3.6-scp-0.12.1
/nix/store/27b3wga51vd07l6rrfligpiqsky628yh-python3.6-scp-0.12.1
```
