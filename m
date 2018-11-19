From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Mon, 19 Nov 2018 23:10:49 +0000
Message-ID: <50802.c440075806@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-440075806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50802&attempt_id=10dc3c76-384b-4d41-9143-ce6b69f91b2a)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
  /nix/store/kyclvsckyzsf85m8pq1y68ci1gr158a0-auto-patchelf-hook.drv
these paths will be fetched (0.06 MiB download, 0.17 MiB unpacked):
  /nix/store/3h4j4qk4996cch5xsxldng4r6a5i4cwb-stdenv-linux
  /nix/store/l2i9gmhz0rsi91mz4pvvvnvzkvi5wl6b-bzip2-1.0.6.0.1-bin
  /nix/store/pmvnf35kg6k2p0z91ac663akazlf7wz6-bzip2-1.0.6.0.1
copying path '/nix/store/pmvnf35kg6k2p0z91ac663akazlf7wz6-bzip2-1.0.6.0.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/l2i9gmhz0rsi91mz4pvvvnvzkvi5wl6b-bzip2-1.0.6.0.1-bin' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/3h4j4qk4996cch5xsxldng4r6a5i4cwb-stdenv-linux' from 'https://nix-cache.s3.amazonaws.com'...
building '/nix/store/kyclvsckyzsf85m8pq1y68ci1gr158a0-auto-patchelf-hook.drv'...
/nix/store/b7aky5y002ipvj34nv6k3dv40z1hlryp-auto-patchelf-hook
```
