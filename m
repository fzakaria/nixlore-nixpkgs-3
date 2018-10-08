From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcheck: init at unstable-2018-09-27
Date: Mon, 08 Oct 2018 18:16:29 +0000
Message-ID: <48048.c427931073@nixpkgs.nixlore.dev>
In-Reply-To: <48048@nixpkgs.nixlore.dev>
References: <48048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48048#issuecomment-427931073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48048&attempt_id=06cabb40-1fdc-4663-838d-b60ad0ccf726)

Attempted: rapidcheck

Partial log (click to expand)
```
-- Installing: /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27/include/rapidcheck/Assertions.h
-- Installing: /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27/include/rapidcheck.h
-- Installing: /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27/share/rapidcheck/cmake/rapidcheckConfig.cmake
-- Installing: /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27/share/rapidcheck/cmake/rapidcheckConfig-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27/lib
patching script interpreter paths in /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27
checking for references to /build in /nix/store/f62zacj94hchiyyxhkqdm52p49hq5qav-rapidcheck-unstable-2018-09-27...
```
