From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: init at 1.8.4
Date: Thu, 02 Aug 2018 14:07:22 +0000
Message-ID: <44342.c409938738@nixpkgs.nixlore.dev>
In-Reply-To: <44342@nixpkgs.nixlore.dev>
References: <44342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44342#issuecomment-409938738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44342&attempt_id=3598c02d-f705-4192-b4b3-7aded0b0c224)

Attempted: tinyproxy

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4
shrinking /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4/sbin/tinyproxy
gzipping man pages under /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4/sbin
patching script interpreter paths in /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4
checking for references to /build in /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4...
moving /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4/sbin/* to /nix/store/vc67fwpmrhy521kvcffisf2fira8n1cr-tinyproxy-1.8.4/bin
```
