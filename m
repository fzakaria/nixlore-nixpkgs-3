From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.rpy2: 2.9.3 -> 2.9.4
Date: Wed, 24 Oct 2018 07:14:45 +0000
Message-ID: <48963.c432540510@nixpkgs.nixlore.dev>
In-Reply-To: <48963@nixpkgs.nixlore.dev>
References: <48963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48963#issuecomment-432540510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48963&attempt_id=fc438b3c-3eda-465d-affb-fa0f8b64b3c0)

Attempted: python36Packages.rpy2

Partial log (click to expand)
```
/build/rpy2-2.9.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/840b0iq44vkk0ki3aabh1wx5bnghjawp-python3.6-rpy2-2.9.4
shrinking /nix/store/840b0iq44vkk0ki3aabh1wx5bnghjawp-python3.6-rpy2-2.9.4/lib/python3.6/site-packages/rpy2/rinterface/_rinterface.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/840b0iq44vkk0ki3aabh1wx5bnghjawp-python3.6-rpy2-2.9.4/lib/python3.6/site-packages/rpy2/rinterface/_rpy_device.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/840b0iq44vkk0ki3aabh1wx5bnghjawp-python3.6-rpy2-2.9.4/lib
patching script interpreter paths in /nix/store/840b0iq44vkk0ki3aabh1wx5bnghjawp-python3.6-rpy2-2.9.4
checking for references to /build in /nix/store/840b0iq44vkk0ki3aabh1wx5bnghjawp-python3.6-rpy2-2.9.4...
/nix/store/840b0iq44vkk0ki3aabh1wx5bnghjawp-python3.6-rpy2-2.9.4
```
