From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.997 -> 0.8.1014
Date: Wed, 23 May 2018 06:45:54 +0000
Message-ID: <40966.c391238463@nixpkgs.nixlore.dev>
In-Reply-To: <40966@nixpkgs.nixlore.dev>
References: <40966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40966#issuecomment-391238463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40966&attempt_id=27086bfc-1e2f-4ebb-bdbb-b91d3306223e)

Attempted: jackett

Partial log (click to expand)
```
  CC       mono_sgen-main-sgen.o
  CCLD     mono-sgen
ln -sf mono-sgen mono
  CC       libmini_la-mini.lo
  CC       libmini_la-mini-runtime.lo
  CC       libmini_la-seq-points.lo
  CC       libmini_la-method-to-ir.lo
building of '/nix/store/sy54la1lskz3c9gb2ppnk2x9ybxj7z10-mono-5.0.1.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/2aw7cnlpiqy1g4kplzxv6dz1yaa3j88g-jackett-0.8.1014.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2aw7cnlpiqy1g4kplzxv6dz1yaa3j88g-jackett-0.8.1014.drv' failed
```
