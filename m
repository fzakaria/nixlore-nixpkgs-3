From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.997 -> 0.8.1014
Date: Sat, 26 May 2018 15:00:13 +0000
Message-ID: <40966.c392266869@nixpkgs.nixlore.dev>
In-Reply-To: <40966@nixpkgs.nixlore.dev>
References: <40966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40966#issuecomment-392266869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40966&attempt_id=013e7dd1-a555-48d9-b2c9-5fb9b25942c0)

Attempted: jackett

Partial log (click to expand)
```
  CC       libmonosgen_la-sgen-gchandles.lo
  CC       libmonosgen_la-sgen-gray.lo
  CC       libmonosgen_la-sgen-hash-table.lo
  CC       libmonosgen_la-sgen-internal.lo
  CC       libmonosgen_la-sgen-layout-stats.lo
  CC       libmonosgen_la-sgen-los.lo
  CC       libmonosgen_la-sgen-marksweep.lo
building of '/nix/store/d0zz8i6m9vfmslflc8ng399sb0cs7vwa-mono-5.0.1.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/sdyx1a8n8n3v7c7lnnjca6fwpqzn6s67-jackett-0.8.1014.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sdyx1a8n8n3v7c7lnnjca6fwpqzn6s67-jackett-0.8.1014.drv' failed
```
