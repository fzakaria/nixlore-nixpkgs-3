From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.14.10 -> 1.14.12
Date: Thu, 08 Mar 2018 15:38:47 +0000
Message-ID: <36487.c371524679@nixpkgs.nixlore.dev>
In-Reply-To: <36487@nixpkgs.nixlore.dev>
References: <36487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36487#issuecomment-371524679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36487&attempt_id=696cb03f-c9ce-4d4a-b625-5c817a8ddb4d)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vszmx0i6l0kfhflsmq26wwlawzchyf56-cairo-1.14.12-dev/lib  /nix/store/vszmx0i6l0kfhflsmq26wwlawzchyf56-cairo-1.14.12-dev/bin
patching script interpreter paths in /nix/store/vszmx0i6l0kfhflsmq26wwlawzchyf56-cairo-1.14.12-dev
/nix/store/vszmx0i6l0kfhflsmq26wwlawzchyf56-cairo-1.14.12-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/vszmx0i6l0kfhflsmq26wwlawzchyf56-cairo-1.14.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/17krx1qgczqpjzy9768lsjgwh2qcj8x0-cairo-1.14.12-devdoc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/17krx1qgczqpjzy9768lsjgwh2qcj8x0-cairo-1.14.12-devdoc
checking for references to /build in /nix/store/17krx1qgczqpjzy9768lsjgwh2qcj8x0-cairo-1.14.12-devdoc...
/nix/store/isclixd3fgwz24gk6pjilcl2d2rvwni3-cairo-1.14.12
```
