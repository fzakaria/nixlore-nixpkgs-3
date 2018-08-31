From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Fri, 31 Aug 2018 06:12:04 +0000
Message-ID: <45682.c417562655@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-417562655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=522f64f8-7082-4d16-ade1-eaff1a0412ed)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/az52scqbziy5s6rq03wilpdvjkxhlk9v-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/az52scqbziy5s6rq03wilpdvjkxhlk9v-opencolorio-1.1.0
/nix/store/az52scqbziy5s6rq03wilpdvjkxhlk9v-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/az52scqbziy5s6rq03wilpdvjkxhlk9v-opencolorio-1.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/srr07dym3ykqq5a6nafbyl2x4dwh9gxm-opencolorio-1.1.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/srr07dym3ykqq5a6nafbyl2x4dwh9gxm-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/srr07dym3ykqq5a6nafbyl2x4dwh9gxm-opencolorio-1.1.0-dev
checking for references to /build in /nix/store/srr07dym3ykqq5a6nafbyl2x4dwh9gxm-opencolorio-1.1.0-dev...
/nix/store/4f4i26wbnrbax991z3g1ikv4whg781sh-opencolorio-1.1.0-bin
```
