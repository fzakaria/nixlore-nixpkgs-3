From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.381 -> 1.9.0.391
Date: Tue, 31 Jul 2018 09:52:18 +0000
Message-ID: <44240.c409163872@nixpkgs.nixlore.dev>
In-Reply-To: <44240@nixpkgs.nixlore.dev>
References: <44240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44240#issuecomment-409163872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44240&attempt_id=a592eb98-3f75-4c59-98b9-24a824683a82)

Attempted: clojure

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/gaw6c28v7g9vljfdfm93dsq5825hmgin-clojure-1.9.0.391
/nix/store/gaw6c28v7g9vljfdfm93dsq5825hmgin-clojure-1.9.0.391/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/gaw6c28v7g9vljfdfm93dsq5825hmgin-clojure-1.9.0.391/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/gaw6c28v7g9vljfdfm93dsq5825hmgin-clojure-1.9.0.391...
shrinking RPATHs of ELF executables and libraries in /nix/store/3jgy243xlyixvsspvk7k2yj1wimi4c9r-clojure-1.9.0.391-prefix
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jgy243xlyixvsspvk7k2yj1wimi4c9r-clojure-1.9.0.391-prefix/libexec
patching script interpreter paths in /nix/store/3jgy243xlyixvsspvk7k2yj1wimi4c9r-clojure-1.9.0.391-prefix
checking for references to /build in /nix/store/3jgy243xlyixvsspvk7k2yj1wimi4c9r-clojure-1.9.0.391-prefix...
/nix/store/gaw6c28v7g9vljfdfm93dsq5825hmgin-clojure-1.9.0.391
```
