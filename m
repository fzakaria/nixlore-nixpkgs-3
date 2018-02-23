From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: explicitly use gfortran6
Date: Fri, 23 Feb 2018 17:34:12 +0000
Message-ID: <35404.c368081278@nixpkgs.nixlore.dev>
In-Reply-To: <35404@nixpkgs.nixlore.dev>
References: <35404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35404#issuecomment-368081278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35404&attempt_id=d3f6b59a-bc94-45d1-aea1-2cc91bf42dcd)

Partial log (click to expand)
```
[xz-5.2.2] checking for immintrin.h... yes
[xz-5.2.2] checking for stdbool.h that conforms to C99... yes
[xz-5.2.2] checking for _Bool... yes
[xz-5.2.2] checking for uint8_t... yes
[xz-5.2.2] checking for uint16_t... yes
[xz-5.2.2] checking for int32_t... yes
[xz-5.2.2] checking for uint32_t... yes
[xz-5.2.2] checking for int64_t... yes
building of ‘/nix/store/xbig8991ds1rp8n75nx3bvisxfxir4mw-sage-8.1.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/xbig8991ds1rp8n75nx3bvisxfxir4mw-sage-8.1.drv’ failed
```
