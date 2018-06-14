From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcms: 1.0.5 -> 1.2.1
Date: Thu, 14 Jun 2018 16:09:47 +0000
Message-ID: <42024.c397350535@nixpkgs.nixlore.dev>
In-Reply-To: <42024@nixpkgs.nixlore.dev>
References: <42024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42024#issuecomment-397350535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42024&attempt_id=d20b2b52-413e-4cbf-8129-f4b84781ae0a)

Attempted: cppcms

Partial log (click to expand)
```
shrinking /nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1/bin/cppcms_config_find_param
shrinking /nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1/lib/libbooster.so.0.2.0
shrinking /nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1/lib/libcppcms.so.1.2.1
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1/lib  /nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1/bin
patching script interpreter paths in /nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1
/nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1/bin/cppcms_run: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1/bin/cppcms_tmpl_cc: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
checking for references to /build in /nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1...
/nix/store/aig3pvw0l4irp3y3wl30jmq62a4cpfyv-cppcms-1.2.1
```
