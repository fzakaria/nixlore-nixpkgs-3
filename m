From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.8 -> 1.12.10
Date: Thu, 09 Aug 2018 11:20:24 +0000
Message-ID: <44789.c411724430@nixpkgs.nixlore.dev>
In-Reply-To: <44789@nixpkgs.nixlore.dev>
References: <44789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44789#issuecomment-411724430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44789&attempt_id=8488bff4-4590-4730-b062-4014039ac607)

Attempted: dbus

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4gh7580vqn6p9bcmgdh8sfg8hgnvqyg7-libmicrohttpd-0.9.59-devdoc
gzipping man pages under /nix/store/4gh7580vqn6p9bcmgdh8sfg8hgnvqyg7-libmicrohttpd-0.9.59-devdoc/share/man/
strip is /nix/store/4c1sp8g7p4vqi562jzj8wbcp84zxp03l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4gh7580vqn6p9bcmgdh8sfg8hgnvqyg7-libmicrohttpd-0.9.59-devdoc
checking for references to /build in /nix/store/4gh7580vqn6p9bcmgdh8sfg8hgnvqyg7-libmicrohttpd-0.9.59-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/qfj3lqv4v2kir6yz1rgga77ksxfqfpjy-libmicrohttpd-0.9.59-info
strip is /nix/store/4c1sp8g7p4vqi562jzj8wbcp84zxp03l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qfj3lqv4v2kir6yz1rgga77ksxfqfpjy-libmicrohttpd-0.9.59-info
checking for references to /build in /nix/store/qfj3lqv4v2kir6yz1rgga77ksxfqfpjy-libmicrohttpd-0.9.59-info...
/nix/store/d2zxmm124dbcg3d3hj9qr7lgrwf2mhsa-dbus-1.12.10
```
