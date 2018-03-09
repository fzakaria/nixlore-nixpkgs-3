From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 15:30:40 +0000
Message-ID: <36657.c371845595@nixpkgs.nixlore.dev>
In-Reply-To: <36657@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#issuecomment-371845595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36657&attempt_id=b14e8afd-3f57-4dde-96ac-18545702aa2b)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lzwsbkfz81zczq3051awaqv5q1kpn06m-libcardiacarrest-11.0-6/lib 
patching script interpreter paths in /nix/store/lzwsbkfz81zczq3051awaqv5q1kpn06m-libcardiacarrest-11.0-6
checking for references to /tmp/nix-build-libcardiacarrest-11.0-6.drv-0 in /nix/store/lzwsbkfz81zczq3051awaqv5q1kpn06m-libcardiacarrest-11.0-6...
shrinking RPATHs of ELF executables and libraries in /nix/store/q0pv6gz0a720rak0cljhl9p3nzr35db6-libcardiacarrest-11.0-6-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0pv6gz0a720rak0cljhl9p3nzr35db6-libcardiacarrest-11.0-6-dev/lib 
patching script interpreter paths in /nix/store/q0pv6gz0a720rak0cljhl9p3nzr35db6-libcardiacarrest-11.0-6-dev
checking for references to /tmp/nix-build-libcardiacarrest-11.0-6.drv-0 in /nix/store/q0pv6gz0a720rak0cljhl9p3nzr35db6-libcardiacarrest-11.0-6-dev...
/nix/store/lzwsbkfz81zczq3051awaqv5q1kpn06m-libcardiacarrest-11.0-6
/nix/store/kzi2nn5ybs34n1hq536wsdzz285a3rpi-libpressureaudio-0.1.11
```
