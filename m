From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Treewide: use more HTTPS-enabled sources
Date: Sun, 25 Nov 2018 13:12:16 +0000
Message-ID: <51001.c441439523@nixpkgs.nixlore.dev>
In-Reply-To: <51001@nixpkgs.nixlore.dev>
References: <51001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51001#issuecomment-441439523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51001&attempt_id=fcd06c7a-f627-46d2-993b-99628420dd1a)

Attempted: libmatheval, super, tiptop, win-spice

Partial log (click to expand)
```
these paths will be fetched (7.48 MiB download, 27.61 MiB unpacked):
  /nix/store/fxdq8dzgd5yds88n3l2mv18kwkwk0291-win-spice-0.11
copying path '/nix/store/fxdq8dzgd5yds88n3l2mv18kwkwk0291-win-spice-0.11' from 'https://cache.nixos.org'...
/nix/store/h1dy883b8r1ca9fpckqnyn956k8ns6bj-libmatheval-1.1.11
/nix/store/sbqcwnja4fndwm3mphwc9p1v7dbav2k8-super-3.30.0
/nix/store/c0vd47wnvlarbxd1mjj8vjca4mhlzw0j-tiptop-2.3.1
/nix/store/fxdq8dzgd5yds88n3l2mv18kwkwk0291-win-spice-0.11
```
