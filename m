From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: fix build by upgrading openssl
Date: Thu, 23 Aug 2018 21:18:07 +0000
Message-ID: <45513.c415574205@nixpkgs.nixlore.dev>
In-Reply-To: <45513@nixpkgs.nixlore.dev>
References: <45513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45513#issuecomment-415574205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45513&attempt_id=bbf6872a-847a-4782-b310-21eb3b19866f)

Attempted: tor

Partial log (click to expand)
```
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/j7960aziv6wwdss7rsyh99s3f94dk876-tor-0.3.3.9/bin
patching script interpreter paths in /nix/store/j7960aziv6wwdss7rsyh99s3f94dk876-tor-0.3.3.9
/nix/store/j7960aziv6wwdss7rsyh99s3f94dk876-tor-0.3.3.9/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/j7960aziv6wwdss7rsyh99s3f94dk876-tor-0.3.3.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/frk0lczrskr4ncsq8nw616xkxkb0yxnv-tor-0.3.3.9-geoip
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/frk0lczrskr4ncsq8nw616xkxkb0yxnv-tor-0.3.3.9-geoip
checking for references to /build in /nix/store/frk0lczrskr4ncsq8nw616xkxkb0yxnv-tor-0.3.3.9-geoip...
/nix/store/j7960aziv6wwdss7rsyh99s3f94dk876-tor-0.3.3.9
```
