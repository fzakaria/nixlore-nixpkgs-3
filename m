From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlcpp: 1.0 -> 1.1
Date: Fri, 13 Jul 2018 11:26:52 +0000
Message-ID: <43474.c404806085@nixpkgs.nixlore.dev>
In-Reply-To: <43474@nixpkgs.nixlore.dev>
References: <43474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43474#issuecomment-404806085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43474&attempt_id=e3ea46c0-c382-4a29-b59a-9be05e31fd82)

Attempted: curlcpp

Partial log (click to expand)
```
-- Installing: /nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1/include/curl_share.h
-- Installing: /nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1/include/curl_utility.h
-- Installing: /nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1/lib/libcurlcpp.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1/lib 
patching script interpreter paths in /nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1
checking for references to /tmp/nix-build-curlcpp-1.1.drv-0 in /nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1...
/nix/store/nhqa7c72clwcn0sljib3pfkpjr0r4wrc-curlcpp-1.1
```
