From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Thu, 02 Aug 2018 21:25:25 +0000
Message-ID: <44308.c410072777@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-410072777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=3bed317c-b0ae-4447-98ba-e951f20c8f1b)

Attempted: llvm

Partial log (click to expand)
```
/nix/store/hr1grr823n3q4bvi0nbj5nd0p26f1dl9-llvm-5.0.2-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/8y7di06q1pilsdlsznbsvmc2jis9rzks-python-2.7.15/bin/python2.7"
/nix/store/hr1grr823n3q4bvi0nbj5nd0p26f1dl9-llvm-5.0.2-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/8y7di06q1pilsdlsznbsvmc2jis9rzks-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/hr1grr823n3q4bvi0nbj5nd0p26f1dl9-llvm-5.0.2-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib
shrinking /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib/lib/libLLVM-5.0.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib/lib
patching script interpreter paths in /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib
checking for references to /build in /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib...
/nix/store/a30m2am2skplnh4rxrwv3zdpqxi6sy5f-llvm-5.0.2
```
