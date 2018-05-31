From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 21:29:41 +0000
Message-ID: <41320.c393686726@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-393686726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41320&attempt_id=7ea371f5-e29d-4b5a-b103-88f45296e944)

Attempted: libbsd

Partial log (click to expand)
```
--- /nix/store/316bnjm5ci5g9zdssbrnrsaly9fzdxjm-bsd-compat-netbsd-7.1.2/share/compat/defs.mk ---
/nix/store/nnkwjkcjqw94knaxpzwl7sysx72xab3z-coreutils-8.29/bin/install -c  -D defs.mk /nix/store/316bnjm5ci5g9zdssbrnrsaly9fzdxjm-bsd-compat-netbsd-7.1.2/share/compat/defs.mk
--- includes ---
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/316bnjm5ci5g9zdssbrnrsaly9fzdxjm-bsd-compat-netbsd-7.1.2
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/316bnjm5ci5g9zdssbrnrsaly9fzdxjm-bsd-compat-netbsd-7.1.2/lib
patching script interpreter paths in /nix/store/316bnjm5ci5g9zdssbrnrsaly9fzdxjm-bsd-compat-netbsd-7.1.2
checking for references to /build in /nix/store/316bnjm5ci5g9zdssbrnrsaly9fzdxjm-bsd-compat-netbsd-7.1.2...
/nix/store/316bnjm5ci5g9zdssbrnrsaly9fzdxjm-bsd-compat-netbsd-7.1.2
```
