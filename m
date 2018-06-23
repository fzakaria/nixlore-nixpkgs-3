From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 18:19:31 +0000
Message-ID: <42409.c399698597@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399698597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42409&attempt_id=9f5fe031-81ce-4dd6-ab4c-071f1f19247d)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
vc_status=1
vc_variable=AUTOMAKE
found
./autotool.sh: fork: Resource temporarily unavailable
 Checking for libtool >= ...
   testing libtoolize...  not found.
  testing glibtoolize...  not found.
***Error***: libtool >=  not found.
builder for '/nix/store/2i2h0pc15dxkzxpzzkhi5wfxbyj7l65x-libtorrent-rasterbar-1.1.7.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/2i2h0pc15dxkzxpzzkhi5wfxbyj7l65x-libtorrent-rasterbar-1.1.7.drv' failed
```
