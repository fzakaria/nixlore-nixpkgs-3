From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Fri, 23 Nov 2018 03:27:16 +0000
Message-ID: <50925.c441149721@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-441149721
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 It doesn't pick, therefore the PKG_CONFIG_PATH.


```
  9993 checking getaddrinfo bug... yes
  9994 Fatal: You must get working getaddrinfo() function.
  9995        or you can specify "--disable-ipv6".
  9996 builder for '/nix/store/gf22ij9b8vw0ljzqays6b9gx9ixrlvj5-python3-3.7.1-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
  9997 cannot build derivation '/nix/store/c79hj954ka2jz77w9ybqnqbjrgjbcxb3-btrfs-progs-4.19-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies co\
       uldn't be built
  9998 error: build of '/nix/store/c79hj954ka2jz77w9ybqnqbjrgjbcxb3-btrfs-progs-4.19-armv7l-unknown-linux-gnueabihf.drv' failed
```

The above is what I get, @matthewbauer .
