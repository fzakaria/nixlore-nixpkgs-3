From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-18.03] slurm: Fix CVE-2018-7033
Date: Mon, 30 Apr 2018 08:37:30 +0000
Message-ID: <39668.c385340169@nixpkgs.nixlore.dev>
In-Reply-To: <39668@nixpkgs.nixlore.dev>
References: <39668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39668#issuecomment-385340169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39668&attempt_id=f4ea22bc-a8f3-4c69-8061-bbe56af0b974)

Attempted: slurm, slurm-full

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3/lib  /nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3/bin  /nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3/sbin
patching script interpreter paths in /nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3
checking for references to /build in /nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3...
moving /nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3/sbin/* to /nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/215s8wijic7xbq6c7ww6jynf8zna3fhg-slurm-17.11.3-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/215s8wijic7xbq6c7ww6jynf8zna3fhg-slurm-17.11.3-dev
checking for references to /build in /nix/store/215s8wijic7xbq6c7ww6jynf8zna3fhg-slurm-17.11.3-dev...
/nix/store/3w0qx83265xm83hqf21ngzr4y7my749n-slurm-17.11.3
/nix/store/3xasng8b17s0y7n2faxfibjhjwjlwbf0-slurm-17.11.3
```
