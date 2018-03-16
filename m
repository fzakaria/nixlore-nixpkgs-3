From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 16 Mar 2018 20:31:49 +0000
Message-ID: <37196.c373836541@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-373836541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=d24163ea-48c6-4d65-80b9-bd54c1b4d61d)

Attempted: arrow-cpp

Partial log (click to expand)
```
-- Installing: /nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0/include/arrow/util/variant/variant_io.h
-- Installing: /nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0/include/arrow/util/variant/variant_visitor.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0
shrinking /nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0/lib/libarrow.so.0.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0/lib 
patching script interpreter paths in /nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0
checking for references to /tmp/nix-build-arrow-cpp-0.8.0.drv-0 in /nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0...
/nix/store/87zv40ly451xldr3rkmbb506rz5l29wm-arrow-cpp-0.8.0
```
