From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.1 -> 1.15.2
Date: Sat, 04 Aug 2018 08:31:33 +0000
Message-ID: <44431.c410433881@nixpkgs.nixlore.dev>
In-Reply-To: <44431@nixpkgs.nixlore.dev>
References: <44431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44431#issuecomment-410433881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44431&attempt_id=5f9579e0-1b8d-41a6-ae81-0e1130b3d96a)

Attempted: tests.nginx

Partial log (click to expand)
```
cannot build derivation '/nix/store/dqbxbfrj1k9z8mx9aqc9lq40yndhn30a-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/krphhfzyajjlz1n125hdv5igbcsa6p1s-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n6d0nxbl1wygcgvn2rwgzhqy5bblq3ry-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xgrr2gsdn74c7cqq6hq5cd7pff6ahbd3-nixos-system-webserver-18.09.git.10a6b80.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5fr84l0gcnqbd9qc0jdvpnq0m96hl248-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1p0w6fidbnhlx2z9z2z7b3bmg0libyc2-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0d9q2mb9kaixsmnvs2a8kcjl08i6ljhn-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a1v969lh50q3ydv1ivb3q6djf6pr9c0v-nixos-test-driver-nginx.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/flibx0vvnz49c8sr7sw599kd7bmqf1rz-vm-test-run-nginx.drv': 1 dependencies couldn't be built
error: build of '/nix/store/flibx0vvnz49c8sr7sw599kd7bmqf1rz-vm-test-run-nginx.drv' failed
```
