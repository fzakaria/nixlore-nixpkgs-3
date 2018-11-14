From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroquery: init at 0.3.8
Date: Wed, 14 Nov 2018 18:46:13 +0000
Message-ID: <50360.c438773670@nixpkgs.nixlore.dev>
In-Reply-To: <50360@nixpkgs.nixlore.dev>
References: <50360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50360#issuecomment-438773670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50360&attempt_id=250720c2-db26-4729-b483-ea9d67ed50d3)

Attempted: python36Packages.astroquery

Partial log (click to expand)
```
Installing collected packages: astroquery
Successfully installed astroquery-0.3.8
/build/astroquery-0.3.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bggiwk55x6yn8l2rlkl0zgyk2a0npqns-python3.6-astroquery-0.3.8
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bggiwk55x6yn8l2rlkl0zgyk2a0npqns-python3.6-astroquery-0.3.8/lib
patching script interpreter paths in /nix/store/bggiwk55x6yn8l2rlkl0zgyk2a0npqns-python3.6-astroquery-0.3.8
checking for references to /build in /nix/store/bggiwk55x6yn8l2rlkl0zgyk2a0npqns-python3.6-astroquery-0.3.8...
pytestcachePhase
```
