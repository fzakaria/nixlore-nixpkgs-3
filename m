From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: 2.8.3 -> 2.8.5
Date: Tue, 20 Nov 2018 21:12:51 +0000
Message-ID: <50859.c440431262@nixpkgs.nixlore.dev>
In-Reply-To: <50859@nixpkgs.nixlore.dev>
References: <50859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50859#issuecomment-440431262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50859&attempt_id=e1355308-a00a-470d-bbef-c718a92926a7)

Attempted: amass

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d6rv2vbaw8zqnffm5mldzwyzf1k72h7l-amass-unstable-2018-11-20-bin/bin
patching script interpreter paths in /nix/store/d6rv2vbaw8zqnffm5mldzwyzf1k72h7l-amass-unstable-2018-11-20-bin
checking for references to /build in /nix/store/d6rv2vbaw8zqnffm5mldzwyzf1k72h7l-amass-unstable-2018-11-20-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/zy1q24xwjrd71simmc68gc4501iyx622-amass-unstable-2018-11-20-wordlists
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zy1q24xwjrd71simmc68gc4501iyx622-amass-unstable-2018-11-20-wordlists
checking for references to /build in /nix/store/zy1q24xwjrd71simmc68gc4501iyx622-amass-unstable-2018-11-20-wordlists...
/nix/store/d6rv2vbaw8zqnffm5mldzwyzf1k72h7l-amass-unstable-2018-11-20-bin
```
