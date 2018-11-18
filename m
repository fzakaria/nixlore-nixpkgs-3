From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.stripe: 2.6.0 -> 2.10.1
Date: Sun, 18 Nov 2018 20:12:42 +0000
Message-ID: <50602.c439721962@nixpkgs.nixlore.dev>
In-Reply-To: <50602@nixpkgs.nixlore.dev>
References: <50602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50602#issuecomment-439721962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50602&attempt_id=329e8dea-2b03-405d-afed-db507a87f6cd)

Attempted: python27Packages.stripe

Partial log (click to expand)
```
Requirement already satisfied: pycparser in /nix/store/0b725vxhbqa8jmz6j72660wqsh0dyzrb-python2.7-pycparser-2.18/lib/python2.7/site-packages (from cffi!=1.11.3,>=1.7->cryptography>=1.3.4; extra == "security"->requests[security]>=2; python_version < "3.0"->stripe==2.10.1) (2.18)
Installing collected packages: stripe
Successfully installed stripe-2.10.1
/build/stripe-2.10.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7allrglwchqkfpx3ac5gsm2a0kq28pq7-python2.7-stripe-2.10.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7allrglwchqkfpx3ac5gsm2a0kq28pq7-python2.7-stripe-2.10.1/lib
patching script interpreter paths in /nix/store/7allrglwchqkfpx3ac5gsm2a0kq28pq7-python2.7-stripe-2.10.1
checking for references to /build in /nix/store/7allrglwchqkfpx3ac5gsm2a0kq28pq7-python2.7-stripe-2.10.1...
```
