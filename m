From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.997 -> 0.8.1014
Date: Wed, 23 May 2018 07:18:55 +0000
Message-ID: <40966.c391245839@nixpkgs.nixlore.dev>
In-Reply-To: <40966@nixpkgs.nixlore.dev>
References: <40966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40966#issuecomment-391245839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40966&attempt_id=ed66f301-6756-48ee-9433-c282ad919e46)

Attempted: jackett

Partial log (click to expand)
```
  CC       libmonosgen_static_la-sgen-debug.lo
  CC       libmonosgen_static_la-sgen-descriptor.lo
  CC       libmonosgen_static_la-sgen-fin-weak-hash.lo
  CC       libmonosgen_static_la-sgen-gc.lo
  CC       libmonosgen_static_la-sgen-gchandles.lo
  CC       libmonosgen_static_la-sgen-gray.lo
  CC       libmonosgen_static_la-sgen-hash-table.lo
building of '/nix/store/d0zz8i6m9vfmslflc8ng399sb0cs7vwa-mono-5.0.1.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/sdyx1a8n8n3v7c7lnnjca6fwpqzn6s67-jackett-0.8.1014.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sdyx1a8n8n3v7c7lnnjca6fwpqzn6s67-jackett-0.8.1014.drv' failed
```
