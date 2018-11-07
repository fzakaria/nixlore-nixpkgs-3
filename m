From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable Rust doctests on Darwin.
Date: Wed, 07 Nov 2018 08:11:00 +0000
Message-ID: <49839.c436539210@nixpkgs.nixlore.dev>
In-Reply-To: <49839@nixpkgs.nixlore.dev>
References: <49839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49839#issuecomment-436539210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49839&attempt_id=44a6808b-fddc-44d7-a43f-3bb3c5f9f158)

Attempted: alacritty, nix-index

Partial log (click to expand)
```
copying path '/nix/store/6amr35ylmd648qcif3migqcq1yxcl8v8-libglvnd-1.0.0' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/9xhc56gqhrsy1p0xhwzw6j79ddh31ikc-libpng-apng-1.6.34' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/z0bh4cgaj6z1g2gkw7i54g3hspbb64rf-libGL-1.0.0' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/g9p94w6fx4hckhalmsk3rk9anapckfwp-freetype-2.9' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/rzsazacxnj78fiwm15v804ykpkpm4dyp-nix-index-0.1.2' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/c394zcr40gx8x97iwyc4xng6glbk02by-fontconfig-2.12.6-lib' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/kvadmbyjd8lg86rz29b1w8n7vzhd9akn-xclip-0.13' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/q812836bwhcyd0535pfn1zxha80b5qbq-alacritty-unstable-0.2.1' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/q812836bwhcyd0535pfn1zxha80b5qbq-alacritty-unstable-0.2.1
/nix/store/rzsazacxnj78fiwm15v804ykpkpm4dyp-nix-index-0.1.2
```
