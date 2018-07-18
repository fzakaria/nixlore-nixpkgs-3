From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.8 -> 3.2.9
Date: Wed, 18 Jul 2018 16:20:24 +0000
Message-ID: <43690.c405990503@nixpkgs.nixlore.dev>
In-Reply-To: <43690@nixpkgs.nixlore.dev>
References: <43690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43690#issuecomment-405990503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43690&attempt_id=1ab12916-66a8-45c6-ac68-3c36b362ff91)

Attempted: osquery

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9
shrinking /nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9/bin/osqueryd
shrinking /nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9/bin/osqueryi
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9/bin
patching script interpreter paths in /nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9
/nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9/etc/init.d/osqueryd: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9...
/nix/store/b2lw86975xgzvyflajjfv17zqskwga4d-osquery-3.2.9
```
