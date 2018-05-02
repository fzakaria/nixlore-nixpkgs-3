From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: create mono4 & mono5 aliases and fix gtk-sharp/pdfmod builds
Date: Wed, 02 May 2018 22:22:35 +0000
Message-ID: <39886.c386139825@nixpkgs.nixlore.dev>
In-Reply-To: <39886@nixpkgs.nixlore.dev>
References: <39886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39886#issuecomment-386139825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39886&attempt_id=e46ed6b2-d604-4beb-9ba1-fba71f9101f8)

Attempted: mono

Partial log (click to expand)
```
make[5]: *** [build/rules.make:224: all-recursive] Error 1
make[4]: *** [Makefile:53: profile-do--basic--all] Error 2
make[3]: *** [Makefile:49: profiles-do--all] Error 2
make[2]: *** [Makefile:636: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.8.0.108/runtime'
make[1]: *** [Makefile:549: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.8.0.108'
make: *** [Makefile:479: all] Error 2
builder for '/nix/store/vl6s26cnxq6kx7pyyjpdvwyamwdlxciz-mono-5.8.0.108.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/vl6s26cnxq6kx7pyyjpdvwyamwdlxciz-mono-5.8.0.108.drv' failed
```
