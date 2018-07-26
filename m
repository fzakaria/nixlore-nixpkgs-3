From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Enable mysqlnd as default
Date: Thu, 26 Jul 2018 11:35:04 +0000
Message-ID: <44117.c408067593@nixpkgs.nixlore.dev>
In-Reply-To: <44117@nixpkgs.nixlore.dev>
References: <44117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44117#issuecomment-408067593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44117&attempt_id=e40934d2-ee04-4f7b-8dd8-44846be7679c)

Attempted: php72

Partial log (click to expand)
```
/nix/store/zmn3m7z9gmqxwvq52qz4cli8qzz8pg8b-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/zmn3m7z9gmqxwvq52qz4cli8qzz8pg8b-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/zmn3m7z9gmqxwvq52qz4cli8qzz8pg8b-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zmn3m7z9gmqxwvq52qz4cli8qzz8pg8b-php-7.2.7...
moving /nix/store/zmn3m7z9gmqxwvq52qz4cli8qzz8pg8b-php-7.2.7/sbin/* to /nix/store/zmn3m7z9gmqxwvq52qz4cli8qzz8pg8b-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gpb3rxw2g127fn488q94s8q00lx01lpb-php-7.2.7-dev
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gpb3rxw2g127fn488q94s8q00lx01lpb-php-7.2.7-dev
checking for references to /build in /nix/store/gpb3rxw2g127fn488q94s8q00lx01lpb-php-7.2.7-dev...
/nix/store/zmn3m7z9gmqxwvq52qz4cli8qzz8pg8b-php-7.2.7
```
