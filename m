From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 3.4.3 -> 3.4.4 (bugfix)
Date: Wed, 01 Aug 2018 13:05:33 +0000
Message-ID: <44267.c409567643@nixpkgs.nixlore.dev>
In-Reply-To: <44267@nixpkgs.nixlore.dev>
References: <44267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44267#issuecomment-409567643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44267&attempt_id=3b631a16-9a19-42d8-a585-d238e9edcb17)

Attempted: ffmpeg

Partial log (click to expand)
```
find: '/nix/store/6srmhkbb1my75hvj6h3fg6bpccyn6pb6-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/6srmhkbb1my75hvj6h3fg6bpccyn6pb6-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/6srmhkbb1my75hvj6h3fg6bpccyn6pb6-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/6srmhkbb1my75hvj6h3fg6bpccyn6pb6-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/6srmhkbb1my75hvj6h3fg6bpccyn6pb6-ffmpeg-3.4.4-doc': No such file or directory
Moving /nix/store/vhyvw249n8rjhpa41hczys6rd8xrmkch-ffmpeg-3.4.4/bin to /nix/store/a92hd519n9xyigyz2mwnmhr200p2774a-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/vhyvw249n8rjhpa41hczys6rd8xrmkch-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/vhyvw249n8rjhpa41hczys6rd8xrmkch-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/6srmhkbb1my75hvj6h3fg6bpccyn6pb6-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/vhyvw249n8rjhpa41hczys6rd8xrmkch-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/a92hd519n9xyigyz2mwnmhr200p2774a-ffmpeg-3.4.4-bin
```
