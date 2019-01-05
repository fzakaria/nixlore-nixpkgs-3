From: "bkase" <bkase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dconf-0.30.1.drv fails to build with linker error on macOS
Date: Sat, 05 Jan 2019 01:52:15 +0000
Message-ID: <53307.c451617856@nixpkgs.nixlore.dev>
In-Reply-To: <53307@nixpkgs.nixlore.dev>
References: <53307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53307#issuecomment-451617856
X-GitHub-Login: bkase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/sr9gz808nw514hnpz1b7zs0ai94d1jcw-test.c.drv
  /nix/store/9bx6g245bjw4grzsqr8f14x7c1dlmj9g-schema-test.drv
these paths will be fetched (37.26 MiB download, 155.29 MiB unpacked):
  /nix/store/0mxhkxc2w2jj1r7hhrq117y1mmlhzjps-gcc-wrapper-7.3.0
  /nix/store/8irll1a805hvbjd8q9hynz8x97afjmk3-libmpc-1.1.0
  /nix/store/lxjpk7f6hglaqp31lwhlm55abcdc6rm3-gcc-7.3.0
  /nix/store/nq1lwkgb7wzh0j2iz33dq03l2xqj1ngg-expand-response-params
  /nix/store/vvy9djpnkxslp8xi0sfxkka1vm92912z-gcc-7.3.0-lib
building '/nix/store/sr9gz808nw514hnpz1b7zs0ai94d1jcw-test.c.drv'...
copying path '/nix/store/nq1lwkgb7wzh0j2iz33dq03l2xqj1ngg-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/vvy9djpnkxslp8xi0sfxkka1vm92912z-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8irll1a805hvbjd8q9hynz8x97afjmk3-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lxjpk7f6hglaqp31lwhlm55abcdc6rm3-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0mxhkxc2w2jj1r7hhrq117y1mmlhzjps-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
building '/nix/store/9bx6g245bjw4grzsqr8f14x7c1dlmj9g-schema-test.drv'...
/nix/store/0mxhkxc2w2jj1r7hhrq117y1mmlhzjps-gcc-wrapper-7.3.0/bin/as: assembler (clang) not installed
builder for '/nix/store/9bx6g245bjw4grzsqr8f14x7c1dlmj9g-schema-test.drv' failed with exit code 1
error: build of '/nix/store/9bx6g245bjw4grzsqr8f14x7c1dlmj9g-schema-test.drv' failed
```
