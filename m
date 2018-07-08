From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 0.12 -> 1.1
Date: Sun, 08 Jul 2018 11:17:07 +0000
Message-ID: <43197.c403280477@nixpkgs.nixlore.dev>
In-Reply-To: <43197@nixpkgs.nixlore.dev>
References: <43197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43197#issuecomment-403280477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43197&attempt_id=f81c943c-273d-4f4a-b41e-d8f13734bc2f)

Attempted: buildah

Partial log (click to expand)
```
copying path '/nix/store/6rnvk9vcywcxingz5h6wnlv3mv54bib9-go-md2man-1.0.6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6zd40ii99f9wgl986n9nv3dkld48agxr-govers-20150109-3b5f175-bin' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/qxhz6hdvxxx6ls8spi5c2v6y7h0zjjby-govers-20150109-3b5f175' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/xqrmhqpd8v0hiir29hlzj6l3l3nb3i0d-buildah-1.1.drv': 8 dependencies couldn't be built
error: build of '/nix/store/xqrmhqpd8v0hiir29hlzj6l3l3nb3i0d-buildah-1.1.drv' failed
```
