From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 10:03:29 +0000
Message-ID: <41261.c393481579@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-393481579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41261&attempt_id=5b256281-2f87-474a-b77e-8775f5d061f6)

Attempted: mininet

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7mdh28mna9hzx19436bb5x61an7arbjj-mininet-2.2.2/bin
patching script interpreter paths in /nix/store/7mdh28mna9hzx19436bb5x61an7arbjj-mininet-2.2.2
checking for references to /build in /nix/store/7mdh28mna9hzx19436bb5x61an7arbjj-mininet-2.2.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/rcs254080wxzx7x3w9888i8sdzpcpxrp-mininet-2.2.2-py
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rcs254080wxzx7x3w9888i8sdzpcpxrp-mininet-2.2.2-py/lib  /nix/store/rcs254080wxzx7x3w9888i8sdzpcpxrp-mininet-2.2.2-py/bin
patching script interpreter paths in /nix/store/rcs254080wxzx7x3w9888i8sdzpcpxrp-mininet-2.2.2-py
checking for references to /build in /nix/store/rcs254080wxzx7x3w9888i8sdzpcpxrp-mininet-2.2.2-py...
/nix/store/7mdh28mna9hzx19436bb5x61an7arbjj-mininet-2.2.2
```
