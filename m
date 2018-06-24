From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmraid: patch to fix users of dmraid when using musl
Date: Sun, 24 Jun 2018 02:09:52 +0000
Message-ID: <42470.c399723500@nixpkgs.nixlore.dev>
In-Reply-To: <42470@nixpkgs.nixlore.dev>
References: <42470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42470#issuecomment-399723500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42470&attempt_id=d4b803e2-06c7-46c8-a0f6-8570f9c696f6)

Attempted: dmraid

Partial log (click to expand)
```
these paths will be fetched (1.97 MiB download, 9.03 MiB unpacked):
  /nix/store/7xi604sbby08ca251bk3w46j3v4kab8d-lvm2-2.02.177
  /nix/store/83ikzl794c4asbs5j5r3byv1vg6qqigh-libaio-0.3.110
  /nix/store/8bfxajbb8dwsinawahvqhdjkp7ha0mvg-dmraid-1.0.0.rc16
  /nix/store/nnqhax2nj8jyhv0c9k58y4xvql5xa3za-thin-provisioning-tools-0.7.6
copying path '/nix/store/83ikzl794c4asbs5j5r3byv1vg6qqigh-libaio-0.3.110' from 'https://cache.nixos.org'...
copying path '/nix/store/nnqhax2nj8jyhv0c9k58y4xvql5xa3za-thin-provisioning-tools-0.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7xi604sbby08ca251bk3w46j3v4kab8d-lvm2-2.02.177' from 'https://cache.nixos.org'...
copying path '/nix/store/8bfxajbb8dwsinawahvqhdjkp7ha0mvg-dmraid-1.0.0.rc16' from 'https://cache.nixos.org'...
/nix/store/8bfxajbb8dwsinawahvqhdjkp7ha0mvg-dmraid-1.0.0.rc16
```
