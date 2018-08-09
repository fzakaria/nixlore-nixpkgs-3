From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.15 -> 0.4.17
Date: Thu, 09 Aug 2018 06:35:12 +0000
Message-ID: <44696.c411652560@nixpkgs.nixlore.dev>
In-Reply-To: <44696@nixpkgs.nixlore.dev>
References: <44696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44696#issuecomment-411652560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44696&attempt_id=50b563ac-8faf-4e6b-b267-207cc1730f13)

Attempted: ipfs

Partial log (click to expand)
```
shrinking /nix/store/m0ig96llv3q38cdyam50zivjq9iy31ay-ipfs-0.4.17-bin/bin/api-startup
shrinking /nix/store/m0ig96llv3q38cdyam50zivjq9iy31ay-ipfs-0.4.17-bin/bin/ma-pipe-unidir
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0ig96llv3q38cdyam50zivjq9iy31ay-ipfs-0.4.17-bin/bin
patching script interpreter paths in /nix/store/m0ig96llv3q38cdyam50zivjq9iy31ay-ipfs-0.4.17-bin
checking for references to /build in /nix/store/m0ig96llv3q38cdyam50zivjq9iy31ay-ipfs-0.4.17-bin...
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/m0ig96llv3q38cdyam50zivjq9iy31ay-ipfs-0.4.17-bin
```
