From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Yosys updates
Date: Wed, 17 Oct 2018 06:41:54 +0000
Message-ID: <48605.c430508445@nixpkgs.nixlore.dev>
In-Reply-To: <48605@nixpkgs.nixlore.dev>
References: <48605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48605#issuecomment-430508445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48605&attempt_id=183c45f8-9511-48e9-86ae-6e935fa5e218)

Attempted: symbiyosys, nextpnr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dxg24w68m84cgi6bqk04534wi1pzzkwq-nextpnr-2018.10.17
shrinking /nix/store/dxg24w68m84cgi6bqk04534wi1pzzkwq-nextpnr-2018.10.17/bin/nextpnr-ice40
shrinking /nix/store/dxg24w68m84cgi6bqk04534wi1pzzkwq-nextpnr-2018.10.17/bin/nextpnr-generic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dxg24w68m84cgi6bqk04534wi1pzzkwq-nextpnr-2018.10.17/bin
patching script interpreter paths in /nix/store/dxg24w68m84cgi6bqk04534wi1pzzkwq-nextpnr-2018.10.17
checking for references to /build in /nix/store/dxg24w68m84cgi6bqk04534wi1pzzkwq-nextpnr-2018.10.17...
postPatchMkspecs
/nix/store/bsrkbz5582wcxww9v5h1bap6lpkg6hf1-symbiyosys-2018.09.12
/nix/store/dxg24w68m84cgi6bqk04534wi1pzzkwq-nextpnr-2018.10.17
```
