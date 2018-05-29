From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boogie: enable usage as a vim plugin
Date: Tue, 29 May 2018 13:28:11 +0000
Message-ID: <40612.c392776472@nixpkgs.nixlore.dev>
In-Reply-To: <40612@nixpkgs.nixlore.dev>
References: <40612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40612#issuecomment-392776472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40612&attempt_id=3509295a-bfe2-4891-8c96-3b5aec347a09)

Attempted: boogie

Partial log (click to expand)
```
 ^~~~~~~~~~~~~~
  CC       libmonoruntimesgen_static_la-custom-attrs.lo
  CC       libmonoruntimesgen_static_la-fdhandle.lo
  CC       libmonoruntimesgen_static_la-gc-stats.lo
building of '/nix/store/zxm7bilfqp4yx159cvfg154mki9lv5bf-mono-5.8.0.108.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wspq7jhw0wbiwj6qbpzg22y4b0rgcnmz-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/01fmm7hqp7xmvg3mc1wn4gf8k1sa78dj-NUnit-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lpfpfkwa31bdw0pizfxv5slpfwxdflv8-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3mw0b218kpzxlkxc2y95p14gh8f5jk51-Boogie-unstable-2018-05-28.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3mw0b218kpzxlkxc2y95p14gh8f5jk51-Boogie-unstable-2018-05-28.drv' failed
```
