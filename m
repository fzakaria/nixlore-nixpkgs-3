From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-dsl: 0.0.9 -> 6.2.1
Date: Mon, 24 Sep 2018 19:39:23 +0000
Message-ID: <47283.c424099039@nixpkgs.nixlore.dev>
In-Reply-To: <47283@nixpkgs.nixlore.dev>
References: <47283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47283#issuecomment-424099039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47283&attempt_id=7296741d-ac34-4f05-abe6-0a5a14ce1f08)

Attempted: python.pkgs.elasticsearch-dsl

Partial log (click to expand)
```
Installing collected packages: elasticsearch-dsl
Successfully installed elasticsearch-dsl-6.2.1
/build/elasticsearch-dsl-6.2.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xbw44p8c8yliyaj2wp1i0sa9wm0pn8ql-python2.7-elasticsearch-dsl-6.2.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbw44p8c8yliyaj2wp1i0sa9wm0pn8ql-python2.7-elasticsearch-dsl-6.2.1/lib
patching script interpreter paths in /nix/store/xbw44p8c8yliyaj2wp1i0sa9wm0pn8ql-python2.7-elasticsearch-dsl-6.2.1
checking for references to /build in /nix/store/xbw44p8c8yliyaj2wp1i0sa9wm0pn8ql-python2.7-elasticsearch-dsl-6.2.1...
/nix/store/xbw44p8c8yliyaj2wp1i0sa9wm0pn8ql-python2.7-elasticsearch-dsl-6.2.1
```
