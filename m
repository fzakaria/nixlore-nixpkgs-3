From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork-classic: fix typo in package name
Date: Thu, 05 Jul 2018 10:09:55 +0000
Message-ID: <43051.c402674214@nixpkgs.nixlore.dev>
In-Reply-To: <43051@nixpkgs.nixlore.dev>
References: <43051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43051#issuecomment-402674214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43051&attempt_id=127e8411-7b0b-4540-b721-4e91da46372e)

Attempted: patchwork-classic

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0
shrinking /nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0/opt/ssb-patchwork-electron/.ssb-patchwork-electron-wrapped
shrinking /nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0/opt/ssb-patchwork-electron/libnode.so
shrinking /nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0/opt/ssb-patchwork-electron/libffmpeg.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0/bin
patching script interpreter paths in /nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0...
/nix/store/wc8s2fnimikpldl4wmzd1knf533jmzxh-patchwork-classic-2.12.0
```
