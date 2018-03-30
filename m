From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.smart_open: fix build, 1.5.6 -> 1.5.7
Date: Fri, 30 Mar 2018 21:24:32 +0000
Message-ID: <38151.c377626662@nixpkgs.nixlore.dev>
In-Reply-To: <38151@nixpkgs.nixlore.dev>
References: <38151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38151#issuecomment-377626662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38151&attempt_id=82f47202-225f-4949-802e-af7d3a879bc3)

Attempted: python27Packages.smart_open, python36Packages.smart_open

Partial log (click to expand)
```
Successfully installed smart-open-1.5.7
/build/smart_open-1.5.7
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8iq1hg8m1lc6azrarc344pqa74axlf0y-python3.6-smart_open-1.5.7
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8iq1hg8m1lc6azrarc344pqa74axlf0y-python3.6-smart_open-1.5.7/lib
patching script interpreter paths in /nix/store/8iq1hg8m1lc6azrarc344pqa74axlf0y-python3.6-smart_open-1.5.7
checking for references to /build in /nix/store/8iq1hg8m1lc6azrarc344pqa74axlf0y-python3.6-smart_open-1.5.7...
/nix/store/9387fr4wrkvmhi0c80n5588932lh2nis-python2.7-smart_open-1.5.7
/nix/store/8iq1hg8m1lc6azrarc344pqa74axlf0y-python3.6-smart_open-1.5.7
```
