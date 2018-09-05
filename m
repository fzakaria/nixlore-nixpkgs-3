From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vala: 0.34.17 -> 0.34.18, 0.36.13 -> 0.36.15, 0.38.9 -> 0.38.10, 0.40.6 -> 0.40.9
Date: Wed, 05 Sep 2018 11:27:56 +0000
Message-ID: <45743.c418696715@nixpkgs.nixlore.dev>
In-Reply-To: <45743@nixpkgs.nixlore.dev>
References: <45743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45743#issuecomment-418696715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45743&attempt_id=be6f3076-4ef4-4719-8232-c8832ddf8940)

Attempted: vala_0_34, vala_0_36, vala_0_38

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/n2q8gsz299dbnma6fw9i9y5v7f2sy56i-vala-0.38.10
/nix/store/n2q8gsz299dbnma6fw9i9y5v7f2sy56i-vala-0.38.10/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n2q8gsz299dbnma6fw9i9y5v7f2sy56i-vala-0.38.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/nbph2nqixwxvizh6fsc7ilvanrhvrr9h-vala-0.38.10-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nbph2nqixwxvizh6fsc7ilvanrhvrr9h-vala-0.38.10-devdoc
checking for references to /build in /nix/store/nbph2nqixwxvizh6fsc7ilvanrhvrr9h-vala-0.38.10-devdoc...
/nix/store/aixfcwla088kf4p085gjyrr2wsp8rb1y-vala-0.34.18
/nix/store/j0qcirzs625ihihvygd56bvg5nbzpsyc-vala-0.36.15
/nix/store/n2q8gsz299dbnma6fw9i9y5v7f2sy56i-vala-0.38.10
```
