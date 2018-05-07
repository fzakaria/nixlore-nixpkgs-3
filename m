From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.0.4 -> 4.1.0
Date: Mon, 07 May 2018 05:35:42 +0000
Message-ID: <40069.c386961814@nixpkgs.nixlore.dev>
In-Reply-To: <40069@nixpkgs.nixlore.dev>
References: <40069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40069#issuecomment-386961814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40069&attempt_id=64c331de-e352-4fee-bddc-089389a6de34)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h72qc3x1w6pangqg3by06zyyfsxdifmp-qbittorrent-4.1.0
shrinking /nix/store/h72qc3x1w6pangqg3by06zyyfsxdifmp-qbittorrent-4.1.0/bin/qbittorrent
gzipping man pages under /nix/store/h72qc3x1w6pangqg3by06zyyfsxdifmp-qbittorrent-4.1.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h72qc3x1w6pangqg3by06zyyfsxdifmp-qbittorrent-4.1.0/bin
patching script interpreter paths in /nix/store/h72qc3x1w6pangqg3by06zyyfsxdifmp-qbittorrent-4.1.0
checking for references to /build in /nix/store/h72qc3x1w6pangqg3by06zyyfsxdifmp-qbittorrent-4.1.0...
postPatchMkspecs
/nix/store/h72qc3x1w6pangqg3by06zyyfsxdifmp-qbittorrent-4.1.0
```
