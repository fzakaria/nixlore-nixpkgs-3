From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 02:56:28 +0000
Message-ID: <50382.c438898831@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#issuecomment-438898831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50382&attempt_id=8ee191e2-85c0-470d-bf48-0688982840a7)

Attempted: python, spruned

Partial log (click to expand)
```
/build/spruned-0.0.4b4/dist /build/spruned-0.0.4b4
Processing ./spruned-0.0.4b4-py3-none-any.whl
Requirement already satisfied: aiohttp in /nix/store/kybynzj8s0x00nnc40jmi4hpfn2p5gbp-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages (from spruned==0.0.4b4) (3.4.4)
Requirement already satisfied: daemonize in /nix/store/wdjwwwr2iv5xcfbxkc72mg7f5s0g80q3-python3.6-daemonize-2.4.2/lib/python3.6/site-packages (from spruned==0.0.4b4) (2.4.2)
Requirement already satisfied: pycoin==0.80 in /nix/store/crvx2zyqca914nnbw0x6qkmf875gs4x6-python3.6-pycoin-0.80/lib/python3.6/site-packages (from spruned==0.0.4b4) (0.80)
Collecting plyvel==0.9.0 (from spruned==0.0.4b4)
  Could not find a version that satisfies the requirement plyvel==0.9.0 (from spruned==0.0.4b4) (from versions: )
No matching distribution found for plyvel==0.9.0 (from spruned==0.0.4b4)
builder for '/nix/store/5jhvwr0x13mjq5a6hclg04c07zh3dkvg-spruned-0.0.4b4.drv' failed with exit code 1
error: build of '/nix/store/5jhvwr0x13mjq5a6hclg04c07zh3dkvg-spruned-0.0.4b4.drv' failed
```
