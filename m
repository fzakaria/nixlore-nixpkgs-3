From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.80 -> 1.82
Date: Thu, 08 Mar 2018 15:21:04 +0000
Message-ID: <36504.c371518973@nixpkgs.nixlore.dev>
In-Reply-To: <36504@nixpkgs.nixlore.dev>
References: <36504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36504#issuecomment-371518973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36504&attempt_id=492dc13b-e18e-403a-8299-e2427c81094c)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bl7sy8wr7a9s443g9r3vk40pywmmxr5c-cppcheck-1.82/bin
patching script interpreter paths in /nix/store/bl7sy8wr7a9s443g9r3vk40pywmmxr5c-cppcheck-1.82
checking for references to /build in /nix/store/bl7sy8wr7a9s443g9r3vk40pywmmxr5c-cppcheck-1.82...
shrinking RPATHs of ELF executables and libraries in /nix/store/swddh2q25jmh1jlnjsi266wdlv8lg2x0-cppcheck-1.82-man
gzipping man pages under /nix/store/swddh2q25jmh1jlnjsi266wdlv8lg2x0-cppcheck-1.82-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/swddh2q25jmh1jlnjsi266wdlv8lg2x0-cppcheck-1.82-man
checking for references to /build in /nix/store/swddh2q25jmh1jlnjsi266wdlv8lg2x0-cppcheck-1.82-man...
/nix/store/bl7sy8wr7a9s443g9r3vk40pywmmxr5c-cppcheck-1.82
```
