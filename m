From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: disable SSE2 extension
Date: Sun, 18 Nov 2018 00:54:36 +0000
Message-ID: <50536.c439659009@nixpkgs.nixlore.dev>
In-Reply-To: <50536@nixpkgs.nixlore.dev>
References: <50536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50536#issuecomment-439659009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50536&attempt_id=88e3073c-21f2-45b8-91cc-7b9f406dbe6f)

Attempted: xercesc

Partial log (click to expand)
```
shrinking /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2/bin/EnumVal
shrinking /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2/bin/DOMPrint
shrinking /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2/bin/DOMCount
shrinking /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2/bin/CreateDOMDocument
shrinking /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2/lib/libxerces-c-3.2.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2/lib  /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2/bin
patching script interpreter paths in /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2
checking for references to /build in /nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2...
/nix/store/r48ils8z2knc2vvnw4x2k8gjmgpg6ggc-xerces-c-3.2.2
```
