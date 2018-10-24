From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.IBMQuantumExperience: 2.0.3 -> 2.0.4
Date: Wed, 24 Oct 2018 15:48:07 +0000
Message-ID: <49022.c432713927@nixpkgs.nixlore.dev>
In-Reply-To: <49022@nixpkgs.nixlore.dev>
References: <49022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49022#issuecomment-432713927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49022&attempt_id=0493b0b1-8664-4ef4-aad3-793371c0d57b)

Attempted: python36Packages.IBMQuantumExperience

Partial log (click to expand)
```
Requirement already satisfied: cffi!=1.11.3,>=1.7 in /nix/store/qdgzqbwjp926yf8hkv7pdrl6p1ds39dr-python3.6-cffi-1.11.5/lib/python3.6/site-packages (from cryptography>=1.3->requests-ntlm->IBMQuantumExperience==2.0.4) (1.11.5)
Requirement already satisfied: pycparser in /nix/store/2gwhdxbcic1qdplkshh8z542zp1c4fng-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi!=1.11.3,>=1.7->cryptography>=1.3->requests-ntlm->IBMQuantumExperience==2.0.4) (2.18)
Installing collected packages: IBMQuantumExperience
Successfully installed IBMQuantumExperience-2.0.4
/private/tmp/nix-build-python3.6-IBMQuantumExperience-2.0.4.drv-0/IBMQuantumExperience-2.0.4
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4825ynzg3j42n4fa1bahf36simmh1rr-python3.6-IBMQuantumExperience-2.0.4/lib
patching script interpreter paths in /nix/store/y4825ynzg3j42n4fa1bahf36simmh1rr-python3.6-IBMQuantumExperience-2.0.4
/nix/store/y4825ynzg3j42n4fa1bahf36simmh1rr-python3.6-IBMQuantumExperience-2.0.4
```
