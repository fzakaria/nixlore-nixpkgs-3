From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gidgethub: init at 2.5.0
Date: Mon, 15 Oct 2018 02:31:57 +0000
Message-ID: <48415.c429690285@nixpkgs.nixlore.dev>
In-Reply-To: <48415@nixpkgs.nixlore.dev>
References: <48415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48415#issuecomment-429690285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48415&attempt_id=df97a430-bdd2-4d5e-8069-77fa3e3f3d87)

Attempted: python3Packages.gidgethub

The following builds were skipped because they don't evaluate on x86_64-linux: python2Packages.gidgethub

Partial log (click to expand)
```
Installing collected packages: gidgethub
Successfully installed gidgethub-2.5.0
/build/gidgethub-2.5.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gc9mba4wpf1rgjlah1m0lxc21k2jdkl1-python3.6-gidgethub-2.5.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gc9mba4wpf1rgjlah1m0lxc21k2jdkl1-python3.6-gidgethub-2.5.0/lib
patching script interpreter paths in /nix/store/gc9mba4wpf1rgjlah1m0lxc21k2jdkl1-python3.6-gidgethub-2.5.0
checking for references to /build in /nix/store/gc9mba4wpf1rgjlah1m0lxc21k2jdkl1-python3.6-gidgethub-2.5.0...
/nix/store/gc9mba4wpf1rgjlah1m0lxc21k2jdkl1-python3.6-gidgethub-2.5.0
```
