From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-alerts: 0.3.3 -> 0.5.0
Date: Mon, 25 Jun 2018 06:51:33 +0000
Message-ID: <42542.c399850003@nixpkgs.nixlore.dev>
In-Reply-To: <42542@nixpkgs.nixlore.dev>
References: <42542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42542#issuecomment-399850003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42542&attempt_id=45417eb2-315f-41a0-bf56-4568f3650ed6)

Attempted: consul-alerts

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/z9a6g9scvqs76z6cv0clsqwhg3bq85rj-consul-alerts-0.5.0-bin/bin
patching script interpreter paths in /nix/store/z9a6g9scvqs76z6cv0clsqwhg3bq85rj-consul-alerts-0.5.0-bin
checking for references to /build in /nix/store/z9a6g9scvqs76z6cv0clsqwhg3bq85rj-consul-alerts-0.5.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/77vgv2p8lmhak4nfg3mg9vqznz797g69-consul-alerts-0.5.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/77vgv2p8lmhak4nfg3mg9vqznz797g69-consul-alerts-0.5.0
/nix/store/77vgv2p8lmhak4nfg3mg9vqznz797g69-consul-alerts-0.5.0/share/go/src/github.com/AcalephStorage/consul-alerts/.buildkite-release: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/77vgv2p8lmhak4nfg3mg9vqznz797g69-consul-alerts-0.5.0/share/go/src/github.com/AcalephStorage/consul-alerts/.buildkite: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/77vgv2p8lmhak4nfg3mg9vqznz797g69-consul-alerts-0.5.0...
/nix/store/z9a6g9scvqs76z6cv0clsqwhg3bq85rj-consul-alerts-0.5.0-bin
```
