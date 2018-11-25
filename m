From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Treewide: use more HTTPS-enabled sources
Date: Sun, 25 Nov 2018 00:08:28 +0000
Message-ID: <51001.c441405186@nixpkgs.nixlore.dev>
In-Reply-To: <51001@nixpkgs.nixlore.dev>
References: <51001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51001#issuecomment-441405186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51001&attempt_id=bb6faefb-2500-47c3-ad1d-749dd3fe39fb)

Attempted: libmatheval, super, tiptop

Partial log (click to expand)
```
these paths will be fetched (0.15 MiB download, 0.96 MiB unpacked):
  /nix/store/c0vd47wnvlarbxd1mjj8vjca4mhlzw0j-tiptop-2.3.1
  /nix/store/h1dy883b8r1ca9fpckqnyn956k8ns6bj-libmatheval-1.1.11
  /nix/store/sbqcwnja4fndwm3mphwc9p1v7dbav2k8-super-3.30.0
copying path '/nix/store/h1dy883b8r1ca9fpckqnyn956k8ns6bj-libmatheval-1.1.11' from 'https://cache.nixos.org'...
copying path '/nix/store/sbqcwnja4fndwm3mphwc9p1v7dbav2k8-super-3.30.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c0vd47wnvlarbxd1mjj8vjca4mhlzw0j-tiptop-2.3.1' from 'https://cache.nixos.org'...
/nix/store/h1dy883b8r1ca9fpckqnyn956k8ns6bj-libmatheval-1.1.11
/nix/store/sbqcwnja4fndwm3mphwc9p1v7dbav2k8-super-3.30.0
/nix/store/c0vd47wnvlarbxd1mjj8vjca4mhlzw0j-tiptop-2.3.1
```
