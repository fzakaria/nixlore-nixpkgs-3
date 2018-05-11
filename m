From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.10 -> 0.18.11
Date: Fri, 11 May 2018 13:34:21 +0000
Message-ID: <40346.c388364968@nixpkgs.nixlore.dev>
In-Reply-To: <40346@nixpkgs.nixlore.dev>
References: <40346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40346#issuecomment-388364968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40346&attempt_id=3a116f92-aee5-4321-aa2e-cf1a30390422)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bba7qya0c3fydkplmcik4iw525vyfkl5-libraw-0.18.11-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bba7qya0c3fydkplmcik4iw525vyfkl5-libraw-0.18.11-dev/lib
patching script interpreter paths in /nix/store/bba7qya0c3fydkplmcik4iw525vyfkl5-libraw-0.18.11-dev
checking for references to /build in /nix/store/bba7qya0c3fydkplmcik4iw525vyfkl5-libraw-0.18.11-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/4bsgi17wwqksfqyfj6pn4sb335cynmfh-libraw-0.18.11-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4bsgi17wwqksfqyfj6pn4sb335cynmfh-libraw-0.18.11-doc
checking for references to /build in /nix/store/4bsgi17wwqksfqyfj6pn4sb335cynmfh-libraw-0.18.11-doc...
/nix/store/0ghav8lhx7nd7rl2d7rhyiwycmh2n618-libraw-0.18.11
```
