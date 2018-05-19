From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:03:04 +0000
Message-ID: <40758.c390391180@nixpkgs.nixlore.dev>
In-Reply-To: <40758@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#issuecomment-390391180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40758&attempt_id=9e74542a-ceb2-4dba-a2b6-019d4209f2c8)

Attempted: wireguard-go

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/j1gn4f4yxj5fhrf2jszn747gc16zz35x-wireguard-go-0.0.20180514-bin/bin
patching script interpreter paths in /nix/store/j1gn4f4yxj5fhrf2jszn747gc16zz35x-wireguard-go-0.0.20180514-bin
checking for references to /build in /nix/store/j1gn4f4yxj5fhrf2jszn747gc16zz35x-wireguard-go-0.0.20180514-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/241657cc6q0f4pgn6jj2zlf100jxpmgi-wireguard-go-0.0.20180514
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/241657cc6q0f4pgn6jj2zlf100jxpmgi-wireguard-go-0.0.20180514
/nix/store/241657cc6q0f4pgn6jj2zlf100jxpmgi-wireguard-go-0.0.20180514/share/go/src/wireguard-go/generate-vendor.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/241657cc6q0f4pgn6jj2zlf100jxpmgi-wireguard-go-0.0.20180514/share/go/src/wireguard-go/tests/netns.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/241657cc6q0f4pgn6jj2zlf100jxpmgi-wireguard-go-0.0.20180514...
/nix/store/j1gn4f4yxj5fhrf2jszn747gc16zz35x-wireguard-go-0.0.20180514-bin
```
