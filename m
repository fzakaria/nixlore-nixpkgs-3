From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocurl: 0.8.0 -> 0.8.1
Date: Tue, 15 May 2018 16:57:20 +0000
Message-ID: <40475.c389238900@nixpkgs.nixlore.dev>
In-Reply-To: <40475@nixpkgs.nixlore.dev>
References: <40475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40475#issuecomment-389238900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40475&attempt_id=6d0d4aaa-8af5-4d31-9163-5f17c4c3662b)

Attempted: ocamlPackages.ocurl

Partial log (click to expand)
```
Installed /nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1/lib/ocaml/4.06.1/site-lib/curl/META
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1
shrinking /nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1/lib/ocaml/4.06.1/site-lib/curl/dllcurl-helper.so
shrinking /nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1/lib/ocaml/4.06.1/site-lib/curl/curl.cmxs
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1/lib
patching script interpreter paths in /nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1
checking for references to /build in /nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1...
/nix/store/9mnnvbbw8inqc24xwh6qpyc6p19fxd1p-ocurl-0.8.1
```
