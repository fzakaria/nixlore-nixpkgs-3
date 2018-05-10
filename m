From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Simplify float handling
Date: Thu, 10 May 2018 22:25:25 +0000
Message-ID: <40307.c388204450@nixpkgs.nixlore.dev>
In-Reply-To: <40307@nixpkgs.nixlore.dev>
References: <40307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40307#issuecomment-388204450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40307&attempt_id=9b5a5b07-3496-4c4b-b2ad-665599ceb9cf)

Attempted: gcc

The following builds were skipped because they don't evaluate on x86_64-darwin: glibc

Partial log (click to expand)
```
copying path '/nix/store/0w4d8h3rzmz55qnsvjws3gp73s3b725m-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/pmyyfc5y127c9gvbmqk2hjj22z2dlx7d-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4k5nnbr26xnykj70n0cwswz1rimq67c3-mpfr-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5lji4d0yk40wyy429y1jf41nwp2rwmmx-cctools-port-895' from 'https://cache.nixos.org'...
copying path '/nix/store/ds22rag9dcqpnjkz8x0c25mk00r07prw-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rwa61h30fadi16nrih9nbsbhlywcrnsg-cctools-binutils-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/iqrx7h54ys5l2aiwb2q6xqimv6pyqr2s-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gainma6wqqdiwgyljpsrmblv92ss0l98-cctools-binutils-darwin-wrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/vbskscr5d782lwwnln3ncmjxj0sjp6xf-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/vbskscr5d782lwwnln3ncmjxj0sjp6xf-gcc-wrapper-7.3.0
```
