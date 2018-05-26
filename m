From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-texture-tools: 2.1.0 -> 2.1.1
Date: Sat, 26 May 2018 19:16:23 +0000
Message-ID: <41109.c392282571@nixpkgs.nixlore.dev>
In-Reply-To: <41109@nixpkgs.nixlore.dev>
References: <41109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41109#issuecomment-392282571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41109&attempt_id=3c15ec7b-8070-481e-bde4-523d29e875d8)

Attempted: nvidia-texture-tools

Partial log (click to expand)
```
[ 36%] Built target squish
[ 37%] Linking CXX static library librg_etc1.a
[ 37%] Built target rg_etc1
[ 38%] Linking CXX static library libEtcLib.a
[ 38%] Built target EtcLib
[ 39%] Linking CXX static library libbutteraugli.a
[ 39%] Built target butteraugli
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/gdi7r1pilm5cg0b5q52k11c8ga6yxjxj-nvidia-texture-tools-2.1.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/gdi7r1pilm5cg0b5q52k11c8ga6yxjxj-nvidia-texture-tools-2.1.1.drv' failed
```
