From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcheck: init at unstable-2018-09-27
Date: Mon, 08 Oct 2018 14:36:15 +0000
Message-ID: <48048.c427859800@nixpkgs.nixlore.dev>
In-Reply-To: <48048@nixpkgs.nixlore.dev>
References: <48048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48048#issuecomment-427859800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48048&attempt_id=00f1c7b5-9d3d-40cd-a161-217baff675c4)

Attempted: rapidcheck

Partial log (click to expand)
```
-- Installing: /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927/include/rapidcheck/Assertions.h
-- Installing: /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927/include/rapidcheck.h
-- Installing: /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927/share/rapidcheck/cmake/rapidcheckConfig.cmake
-- Installing: /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927/share/rapidcheck/cmake/rapidcheckConfig-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927/lib
patching script interpreter paths in /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927
checking for references to /build in /nix/store/cbs7747i8qqks59yf893vkjiy08v5m8v-rapidcheck-git-20180927...
```
