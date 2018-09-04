From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monero updates
Date: Tue, 04 Sep 2018 10:41:32 +0000
Message-ID: <46033.c418321241@nixpkgs.nixlore.dev>
In-Reply-To: <46033@nixpkgs.nixlore.dev>
References: <46033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46033#issuecomment-418321241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46033&attempt_id=94e0c777-0c06-4c19-b916-f8f07f155276)

Attempted: monero, monero-gui

Partial log (click to expand)
```
shrinking /nix/store/rjiafqjc4m21xa218j92c6gmwx485avy-monero-gui-0.12.3.0/bin/monero-wallet-gui
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjiafqjc4m21xa218j92c6gmwx485avy-monero-gui-0.12.3.0/bin
patching script interpreter paths in /nix/store/rjiafqjc4m21xa218j92c6gmwx485avy-monero-gui-0.12.3.0
checking for references to /build in /nix/store/rjiafqjc4m21xa218j92c6gmwx485avy-monero-gui-0.12.3.0...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/pd9q0likpf94mx1fxh8nghz133wzipfy-monero-0.12.3.0
/nix/store/rjiafqjc4m21xa218j92c6gmwx485avy-monero-gui-0.12.3.0
```
