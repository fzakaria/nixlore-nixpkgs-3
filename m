From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy304: dead link (again)
Date: Sat, 13 Apr 2019 15:21:11 +0000
Message-ID: <59354.c482820840@nixpkgs.nixlore.dev>
In-Reply-To: <59354@nixpkgs.nixlore.dev>
References: <59354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59354#issuecomment-482820840
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The invalid character can be fixed by just passing a value to `--name` since the "basename" is invalid.

```
➜ nix-universal-prefetch fetchurl --url 'mirror://debian/pool/non-free/n/nvidia-graphics-drivers-legacy-304xx/nvidia-graphics-drivers-legacy-304xx_304.137-5~deb9u1.debian.tar.xz' --name test.debian.tar.xz
0wy135nfkqcygl16nljr335x3fp0r0qm7npx5ywbyy85lbwa62q6
```
