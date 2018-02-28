From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabios: 1.9.3 -> 1.11.0
Date: Wed, 28 Feb 2018 04:08:32 +0000
Message-ID: <36014.c369115261@nixpkgs.nixlore.dev>
In-Reply-To: <36014@nixpkgs.nixlore.dev>
References: <36014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36014#issuecomment-369115261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36014&attempt_id=d6c45a24-ac69-49e4-95e3-04b3088b40e3)

Partial log (click to expand)
```
  Prepping out/bios.bin.prep
Total size: 128672  Fixed: 71456  Free: 2400 (used 98.2% of 128KiB rom)
  Creating out/Csm16.bin
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m55my69q0dc6rbvf7sfz3mln7vca1d53-seabios-1.11.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m55my69q0dc6rbvf7sfz3mln7vca1d53-seabios-1.11.0
checking for references to /tmp/nix-build-seabios-1.11.0.drv-0 in /nix/store/m55my69q0dc6rbvf7sfz3mln7vca1d53-seabios-1.11.0...
/nix/store/m55my69q0dc6rbvf7sfz3mln7vca1d53-seabios-1.11.0
```
