From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: init at 2.10.1
Date: Fri, 10 Aug 2018 07:47:24 +0000
Message-ID: <44859.c412004389@nixpkgs.nixlore.dev>
In-Reply-To: <44859@nixpkgs.nixlore.dev>
References: <44859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44859#issuecomment-412004389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44859&attempt_id=1d1c5981-cb06-4135-8b41-62032be88fa6)

Attempted: mosml

Partial log (click to expand)
```
shrinking /nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1/bin/mosmlyac
shrinking /nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1/bin/camlrunm
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1/lib  /nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1/bin
patching script interpreter paths in /nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1
/nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1/bin/mosmllex: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1/bin/mosmlc: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1/bin/mosml: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1...
/nix/store/2l2c36cxgq1v3km4jmpk47ngr0dxhrhy-mosml-2.10.1
```
