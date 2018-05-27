From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.17 -> 7.1.18
Date: Sun, 27 May 2018 17:49:28 +0000
Message-ID: <41145.c392350608@nixpkgs.nixlore.dev>
In-Reply-To: <41145@nixpkgs.nixlore.dev>
References: <41145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41145#issuecomment-392350608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41145&attempt_id=7fe92d68-7875-4515-94d3-a2d347f8575b)

Attempted: php71

Partial log (click to expand)
```
/nix/store/5pjyd0dbb0hajcy0sjff8i81chakl051-php-7.1.18/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/5pjyd0dbb0hajcy0sjff8i81chakl051-php-7.1.18/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/5pjyd0dbb0hajcy0sjff8i81chakl051-php-7.1.18/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5pjyd0dbb0hajcy0sjff8i81chakl051-php-7.1.18...
moving /nix/store/5pjyd0dbb0hajcy0sjff8i81chakl051-php-7.1.18/sbin/* to /nix/store/5pjyd0dbb0hajcy0sjff8i81chakl051-php-7.1.18/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/i7a5xbi13fd2yxrlklfh83k5p1hvysbf-php-7.1.18-dev
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i7a5xbi13fd2yxrlklfh83k5p1hvysbf-php-7.1.18-dev
checking for references to /build in /nix/store/i7a5xbi13fd2yxrlklfh83k5p1hvysbf-php-7.1.18-dev...
/nix/store/5pjyd0dbb0hajcy0sjff8i81chakl051-php-7.1.18
```
