From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcunit: 3.0 -> 3.0.2
Date: Tue, 06 Feb 2018 15:12:11 +0000
Message-ID: <34669.c363452132@nixpkgs.nixlore.dev>
In-Reply-To: <34669@nixpkgs.nixlore.dev>
References: <34669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34669#issuecomment-363452132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34669&attempt_id=438c4764-73fa-4c6c-b89e-8ac5af71d1db)

Partial log (click to expand)
```
-- Installing: /nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2/share/BCUnit/Memory-Dump.dtd
-- Installing: /nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2/share/BCUnit/Memory-Dump.xsl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2
shrinking /nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2/lib/libbcunit.so.1.0.1
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2/lib 
patching script interpreter paths in /nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2
checking for references to /tmp/nix-build-bcunit-3.0.2.drv-0 in /nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2...
/nix/store/8yp9dij0l4zawkvjynvyq49x9jdjl6lf-bcunit-3.0.2
```
