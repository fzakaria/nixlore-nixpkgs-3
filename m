From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: Simplify this old Hurd condition
Date: Mon, 14 May 2018 17:27:21 +0000
Message-ID: <40509.c388897801@nixpkgs.nixlore.dev>
In-Reply-To: <40509@nixpkgs.nixlore.dev>
References: <40509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40509#issuecomment-388897801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40509&attempt_id=c8b034db-410f-4a1e-b328-54209dc23832)

Attempted: gcc

Partial log (click to expand)
```
  /nix/store/r8l4175z7risrdpinxz9m0v81wdpnn4g-cctools-binutils-darwin-wrapper
  /nix/store/wf58m510x6g6ik42pxi0ddbwyh3vxilx-libmpc-1.1.0
copying path '/nix/store/g73xs45jy9cpqj326gkw6xh9chqfdp8x-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/msv4lrxlcz9yq0lqmv05m8c878fcyhfw-cctools-binutils-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/il6yvbnfqgh4gmrx3kxnr9ggsmk26zyq-mpfr-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/wf58m510x6g6ik42pxi0ddbwyh3vxilx-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r8l4175z7risrdpinxz9m0v81wdpnn4g-cctools-binutils-darwin-wrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/hx3siphz67qji0ag17hnnblywi3136z2-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7j56b0vlaw1klmvscjz7sgkaplah7dyn-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/7j56b0vlaw1klmvscjz7sgkaplah7dyn-gcc-wrapper-7.3.0
```
