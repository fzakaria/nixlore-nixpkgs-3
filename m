From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.29.1 -> 0.30.2
Date: Thu, 09 Aug 2018 03:06:36 +0000
Message-ID: <44797.c411621914@nixpkgs.nixlore.dev>
In-Reply-To: <44797@nixpkgs.nixlore.dev>
References: <44797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44797#issuecomment-411621914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44797&attempt_id=0e04ce88-c470-4bd5-a243-1aad624c2d96)

Attempted: cadvisor

Partial log (click to expand)
```
github.com/google/cadvisor
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lajql6qwph7z49c0xgwhqkcp2fcpx262-cadvisor-0.30.2
shrinking /nix/store/lajql6qwph7z49c0xgwhqkcp2fcpx262-cadvisor-0.30.2/bin/cadvisor
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lajql6qwph7z49c0xgwhqkcp2fcpx262-cadvisor-0.30.2/bin
patching script interpreter paths in /nix/store/lajql6qwph7z49c0xgwhqkcp2fcpx262-cadvisor-0.30.2
checking for references to /build in /nix/store/lajql6qwph7z49c0xgwhqkcp2fcpx262-cadvisor-0.30.2...
/nix/store/lajql6qwph7z49c0xgwhqkcp2fcpx262-cadvisor-0.30.2
```
