From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.19.8 -> 0.19.8.1
Date: Thu, 08 Mar 2018 16:59:28 +0000
Message-ID: <36530.c371551308@nixpkgs.nixlore.dev>
In-Reply-To: <36530@nixpkgs.nixlore.dev>
References: <36530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36530#issuecomment-371551308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36530&attempt_id=c3e777a2-dd48-4aa6-8a15-010a9bd9abe4)

Partial log (click to expand)
```
cannot build derivation '/nix/store/y06iw4kcf2n7ljc8cx6hwfbgbxvg3n0c-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/prn79z0qd6lfmdkvlzrqx5vrsv5q8v3x-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mwaji7zz0mqsnn52qsavpp0n2hzww9yp-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ab0x1fzg20rc3y4r7glajrpxdsffmyw8-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j475h0r6jz3vpp58cfg1fyym5xqnzhsm-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w0x7rmmsprdj0f8diikxniabjb917m7d-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/s243f93g85fs3l5n284cghp37790cg4y-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ck0dk78cqpnb31nsz4c2nhh3k342lb8k-gettext-0.19.8.1.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qpzmp9iiyqsc1w1agj9sd5cn878m9gg1-gettext-0.19.8.1.drv': 5 dependencies couldn't be built
error: build of '/nix/store/qpzmp9iiyqsc1w1agj9sd5cn878m9gg1-gettext-0.19.8.1.drv' failed
```
