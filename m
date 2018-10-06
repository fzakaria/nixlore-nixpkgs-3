From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: skip building the website
Date: Sat, 06 Oct 2018 19:40:17 +0000
Message-ID: <47981.c427600938@nixpkgs.nixlore.dev>
In-Reply-To: <47981@nixpkgs.nixlore.dev>
References: <47981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47981#issuecomment-427600938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47981&attempt_id=52bb1409-f7da-4fb6-a696-e4624f4602c4)

Attempted: jsonnet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2
shrinking /nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2/lib/libjsonnet.so
shrinking /nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2/bin/jsonnet
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2/lib  /nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2/bin
patching script interpreter paths in /nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2
checking for references to /build in /nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2...
/nix/store/5ma17yf70kdan2kc3j8056gp81r4abmf-jsonnet-0.11.2
```
