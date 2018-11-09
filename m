From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmetrics: init at 1.5.0
Date: Fri, 09 Nov 2018 14:09:46 +0000
Message-ID: <49867.c437370158@nixpkgs.nixlore.dev>
In-Reply-To: <49867@nixpkgs.nixlore.dev>
References: <49867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49867#issuecomment-437370158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49867&attempt_id=7d2c9887-53fd-479a-aacd-8d820871f552)

Attempted: pgmetrics

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h1n58aafgzyqaigjzb5lg6pxmfh2cqk0-pgmetrics-1.5.0-bin
shrinking /nix/store/h1n58aafgzyqaigjzb5lg6pxmfh2cqk0-pgmetrics-1.5.0-bin/bin/pgmetrics
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1n58aafgzyqaigjzb5lg6pxmfh2cqk0-pgmetrics-1.5.0-bin/bin
patching script interpreter paths in /nix/store/h1n58aafgzyqaigjzb5lg6pxmfh2cqk0-pgmetrics-1.5.0-bin
checking for references to /build in /nix/store/h1n58aafgzyqaigjzb5lg6pxmfh2cqk0-pgmetrics-1.5.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/h1n58aafgzyqaigjzb5lg6pxmfh2cqk0-pgmetrics-1.5.0-bin
```
