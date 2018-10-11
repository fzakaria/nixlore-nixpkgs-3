From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs: 2.5.0 -> 2.6.0
Date: Thu, 11 Oct 2018 23:25:35 +0000
Message-ID: <48233.c429154530@nixpkgs.nixlore.dev>
In-Reply-To: <48233@nixpkgs.nixlore.dev>
References: <48233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48233#issuecomment-429154530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48233&attempt_id=96a487bd-8fbe-45f0-8fa5-314c77bc8cfe)

Attempted: kbfs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5nb51al3ak8css31fl9wi6awsqgx8y04-kbfs-2.6.0-bin
shrinking /nix/store/5nb51al3ak8css31fl9wi6awsqgx8y04-kbfs-2.6.0-bin/bin/kbfsfuse
shrinking /nix/store/5nb51al3ak8css31fl9wi6awsqgx8y04-kbfs-2.6.0-bin/bin/git-remote-keybase
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nb51al3ak8css31fl9wi6awsqgx8y04-kbfs-2.6.0-bin/bin
patching script interpreter paths in /nix/store/5nb51al3ak8css31fl9wi6awsqgx8y04-kbfs-2.6.0-bin
checking for references to /build in /nix/store/5nb51al3ak8css31fl9wi6awsqgx8y04-kbfs-2.6.0-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/5nb51al3ak8css31fl9wi6awsqgx8y04-kbfs-2.6.0-bin
```
