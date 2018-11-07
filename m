From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.snapcast: init at 2.0.9
Date: Wed, 07 Nov 2018 08:10:01 +0000
Message-ID: <49591.c436538971@nixpkgs.nixlore.dev>
In-Reply-To: <49591@nixpkgs.nixlore.dev>
References: <49591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49591#issuecomment-436538971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49591&attempt_id=9eb2fe63-5dc1-4de4-a574-965db517744f)

Attempted: python3Packages.snapcast

The following builds were skipped because they don't evaluate on x86_64-linux: python2Packages.snapcast

Partial log (click to expand)
```
Installing collected packages: snapcast
Successfully installed snapcast-2.0.9
/build/snapcast-2.0.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cwi31r7jkixrlijcl91hf10c731ic8sm-python3.6-snapcast-2.0.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwi31r7jkixrlijcl91hf10c731ic8sm-python3.6-snapcast-2.0.9/lib
patching script interpreter paths in /nix/store/cwi31r7jkixrlijcl91hf10c731ic8sm-python3.6-snapcast-2.0.9
checking for references to /build in /nix/store/cwi31r7jkixrlijcl91hf10c731ic8sm-python3.6-snapcast-2.0.9...
/nix/store/cwi31r7jkixrlijcl91hf10c731ic8sm-python3.6-snapcast-2.0.9
```
