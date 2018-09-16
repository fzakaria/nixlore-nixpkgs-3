From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: 6.4 -> 6.6
Date: Sun, 16 Sep 2018 02:53:17 +0000
Message-ID: <46725.c421678177@nixpkgs.nixlore.dev>
In-Reply-To: <46725@nixpkgs.nixlore.dev>
References: <46725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46725#issuecomment-421678177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46725&attempt_id=bf3a9e3f-167b-4a7c-b012-c1f2b6cf2d7b)

Attempted: libertinus

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash
make: Nothing to be done for 'all'.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/14syjlylhfyq8sbd052ciaw2r7pa1iap-libertinus-6.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/14syjlylhfyq8sbd052ciaw2r7pa1iap-libertinus-6.6
checking for references to /build in /nix/store/14syjlylhfyq8sbd052ciaw2r7pa1iap-libertinus-6.6...
/nix/store/14syjlylhfyq8sbd052ciaw2r7pa1iap-libertinus-6.6
```
