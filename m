From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc7: fix native and cross-musl build, sync w/gcc6 fixes
Date: Thu, 22 Feb 2018 03:37:53 +0000
Message-ID: <35310.c367557469@nixpkgs.nixlore.dev>
In-Reply-To: <35310@nixpkgs.nixlore.dev>
References: <35310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35310#issuecomment-367557469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35310&attempt_id=e52d7fbe-17f9-4a4f-bcf8-657bb6615582)

Partial log (click to expand)
```
  /nix/store/pxas4iymr7nmiw8v2f9dpdjc20n6c0dv-expand-response-params
  /nix/store/zqz10zwkg8szv3r6hh716rai9shgack3-isl-0.17.1
copying path '/nix/store/pxas4iymr7nmiw8v2f9dpdjc20n6c0dv-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/02wdcrzydpjdgygrifgkkxi5qsl5866w-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/zqz10zwkg8szv3r6hh716rai9shgack3-isl-0.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0vj17gip63r5ix80qfjxixmjf3rpm6lh-mpfr-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bnljkawp8gjg3jbn6kc9ja20byfxsg73-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mqv160qjigci73nwyfa9pk1a4aphlqnw-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2amadx7k6dklsmjmp6bp4cby8jrg73ay-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/2amadx7k6dklsmjmp6bp4cby8jrg73ay-gcc-wrapper-7.3.0
```
