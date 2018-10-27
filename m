From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: fix darwin build
Date: Sat, 27 Oct 2018 18:38:20 +0000
Message-ID: <49295.c433644996@nixpkgs.nixlore.dev>
In-Reply-To: <49295@nixpkgs.nixlore.dev>
References: <49295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49295#issuecomment-433644996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49295&attempt_id=3223ca30-3056-4481-9dc8-82cc3bdfbc67)

Attempted: rust-cbindgen

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6mmrzfcn37k8cwaq20wwg5kqyaf07dc7-rust-cbindgen-0.6.3
shrinking /nix/store/6mmrzfcn37k8cwaq20wwg5kqyaf07dc7-rust-cbindgen-0.6.3/bin/cbindgen
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mmrzfcn37k8cwaq20wwg5kqyaf07dc7-rust-cbindgen-0.6.3/bin
patching script interpreter paths in /nix/store/6mmrzfcn37k8cwaq20wwg5kqyaf07dc7-rust-cbindgen-0.6.3
checking for references to /build in /nix/store/6mmrzfcn37k8cwaq20wwg5kqyaf07dc7-rust-cbindgen-0.6.3...
/nix/store/6mmrzfcn37k8cwaq20wwg5kqyaf07dc7-rust-cbindgen-0.6.3
```
