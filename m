From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.2.25 -> 1.2.26
Date: Fri, 08 Jun 2018 05:06:27 +0000
Message-ID: <41655.c395648283@nixpkgs.nixlore.dev>
In-Reply-To: <41655@nixpkgs.nixlore.dev>
References: <41655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41655#issuecomment-395648283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41655&attempt_id=c7af9be0-fbb4-4fdf-9664-fd73f6f72651)

Attempted: xmlsec

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/p5d2k8sq5i8v639jwvg5q38hqxy5v114-xmlsec-1.2.26/lib  /nix/store/p5d2k8sq5i8v639jwvg5q38hqxy5v114-xmlsec-1.2.26/bin
patching script interpreter paths in /nix/store/p5d2k8sq5i8v639jwvg5q38hqxy5v114-xmlsec-1.2.26
checking for references to /build in /nix/store/p5d2k8sq5i8v639jwvg5q38hqxy5v114-xmlsec-1.2.26...
shrinking RPATHs of ELF executables and libraries in /nix/store/q107h9qg5ykia49na67bjkqjkwqzpcdy-xmlsec-1.2.26-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q107h9qg5ykia49na67bjkqjkwqzpcdy-xmlsec-1.2.26-dev/lib  /nix/store/q107h9qg5ykia49na67bjkqjkwqzpcdy-xmlsec-1.2.26-dev/bin
patching script interpreter paths in /nix/store/q107h9qg5ykia49na67bjkqjkwqzpcdy-xmlsec-1.2.26-dev
/nix/store/q107h9qg5ykia49na67bjkqjkwqzpcdy-xmlsec-1.2.26-dev/bin/xmlsec1-config: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/q107h9qg5ykia49na67bjkqjkwqzpcdy-xmlsec-1.2.26-dev...
/nix/store/p5d2k8sq5i8v639jwvg5q38hqxy5v114-xmlsec-1.2.26
```
