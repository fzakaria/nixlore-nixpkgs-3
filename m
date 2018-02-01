From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] dovecot: fix CVE-2017-15132
Date: Thu, 01 Feb 2018 05:37:26 +0000
Message-ID: <34482.c362164068@nixpkgs.nixlore.dev>
In-Reply-To: <34482@nixpkgs.nixlore.dev>
References: <34482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34482#issuecomment-362164068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34482&attempt_id=none)

Partial log (click to expand)
```
cannot build derivation '/nix/store/qqyr2v8ylw6y9xdp5mmkdsbpqissk13y-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8k3lg5643y4x4a6jw5807nksnqsrfxf3-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nlvq6ljqn50bfchbyqjhjhpkpdqvj2dn-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/sbk8lqzlsrd9cnhxnsaixl95npph8j83-nixos-system-machine-17.09.git.b69010b.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zzw6k1dhp81ssx404lpgjd28y0hwjcyy-reginfo.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s3ddwhxfb122w1vbp0b45nrcqp4bnlx8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wfjqxs5im4pg3sf35fngg718a1n14wir-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q94zv374p5w3k365z4rwh0qf6iqndna0-nixos-test-driver-dovecot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/badmjwg0d104gvndirw69mvxs48nxpwh-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/badmjwg0d104gvndirw69mvxs48nxpwh-vm-test-run-dovecot.drv' failed
```
