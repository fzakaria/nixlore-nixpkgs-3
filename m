From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-surfboard-exporter: init at 2.0.0
Date: Tue, 01 May 2018 21:03:41 +0000
Message-ID: <31645.c385789669@nixpkgs.nixlore.dev>
In-Reply-To: <31645@nixpkgs.nixlore.dev>
References: <31645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31645#issuecomment-385789669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31645&attempt_id=17b5c7dd-fd11-4b2c-b460-c204958080ca)

Attempted: prometheus-surfboard-exporter

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x9d90m3pyqsdq73dkrx3iq8yq7p1isqb-surfboard_exporter-2.0.0-bin/bin
patching script interpreter paths in /nix/store/x9d90m3pyqsdq73dkrx3iq8yq7p1isqb-surfboard_exporter-2.0.0-bin
checking for references to /build in /nix/store/x9d90m3pyqsdq73dkrx3iq8yq7p1isqb-surfboard_exporter-2.0.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/xjnikwhsq09fk262pcjfay797wxv67mr-surfboard_exporter-2.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xjnikwhsq09fk262pcjfay797wxv67mr-surfboard_exporter-2.0.0
/nix/store/xjnikwhsq09fk262pcjfay797wxv67mr-surfboard_exporter-2.0.0/share/go/src/github.com/ipstatic/surfboard_exporter/after_success.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xjnikwhsq09fk262pcjfay797wxv67mr-surfboard_exporter-2.0.0...
/nix/store/x9d90m3pyqsdq73dkrx3iq8yq7p1isqb-surfboard_exporter-2.0.0-bin
```
