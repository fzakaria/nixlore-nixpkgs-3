From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Mon, 19 Mar 2018 20:32:47 +0000
Message-ID: <37196.c374364094@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374364094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=977e4e4b-e7fa-4f27-8f50-e133cf1563d6)

Attempted: arrow-cpp, gflags, rapidjson

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0
shrinking /nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0/lib/libarrow_python.so.0.0.0
shrinking /nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0/lib/libarrow.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0/lib
patching script interpreter paths in /nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0
checking for references to /build in /nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0...
/nix/store/8jh52ai60mhv6qi81jldan8jc0dvxpci-arrow-cpp-0.8.0
/nix/store/1gjj5wfp5wrrnxkj8az9w0hahhsxrh0i-gflags-2.2.1
/nix/store/lcrbga4w0dh69b2kkbii0bvckn6d52as-rapidjson-1.1.0
```
