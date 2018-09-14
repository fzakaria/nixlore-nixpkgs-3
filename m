From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Fri, 14 Sep 2018 18:58:37 +0000
Message-ID: <46669.c421453572@nixpkgs.nixlore.dev>
In-Reply-To: <46669@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#issuecomment-421453572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46669&attempt_id=4fbc1e24-c322-4ac7-9f78-4faea7de34b6)

Attempted: findutils

Partial log (click to expand)
```
shrinking /nix/store/pb8rmhpjskvxqgnnh0cgwxniwnlrxgxk-findutils-4.6.0/bin/find
shrinking /nix/store/pb8rmhpjskvxqgnnh0cgwxniwnlrxgxk-findutils-4.6.0/bin/xargs
shrinking /nix/store/pb8rmhpjskvxqgnnh0cgwxniwnlrxgxk-findutils-4.6.0/bin/locate
gzipping man pages under /nix/store/pb8rmhpjskvxqgnnh0cgwxniwnlrxgxk-findutils-4.6.0/share/man/
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/pb8rmhpjskvxqgnnh0cgwxniwnlrxgxk-findutils-4.6.0/libexec  /nix/store/pb8rmhpjskvxqgnnh0cgwxniwnlrxgxk-findutils-4.6.0/bin
checking for references to /build in /nix/store/pb8rmhpjskvxqgnnh0cgwxniwnlrxgxk-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/bjwdb2yx1vdlw178g440bhz449al9a2l-findutils-4.6.0-info
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/bjwdb2yx1vdlw178g440bhz449al9a2l-findutils-4.6.0-info...
```
