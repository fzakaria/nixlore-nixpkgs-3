From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: add old version 1.10.8
Date: Mon, 11 Jun 2018 18:00:23 +0000
Message-ID: <41822.c396331787@nixpkgs.nixlore.dev>
In-Reply-To: <41822@nixpkgs.nixlore.dev>
References: <41822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41822#issuecomment-396331787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41822&attempt_id=014a2d7f-ead2-483b-a121-ea49bb5abb09)

Attempted: asio_1_10, asio_1_12

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/asio-1.10.8'
make[1]: Leaving directory '/build/asio-1.10.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l4j47lgcqwmqbjl57y7v9hhvav0siif7-asio-1.10.8
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l4j47lgcqwmqbjl57y7v9hhvav0siif7-asio-1.10.8
checking for references to /build in /nix/store/l4j47lgcqwmqbjl57y7v9hhvav0siif7-asio-1.10.8...
/nix/store/l4j47lgcqwmqbjl57y7v9hhvav0siif7-asio-1.10.8
/nix/store/90342vk7cmsv176pp3am4p8hrbynckk3-asio-1.12.1
```
