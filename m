From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-2.*: Clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 20:41:28 +0000
Message-ID: <37651.c375450441@nixpkgs.nixlore.dev>
In-Reply-To: <37651@nixpkgs.nixlore.dev>
References: <37651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37651#issuecomment-375450441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37651&attempt_id=84e0efb2-d9d3-4f94-a66e-441764c7c0d6)

Attempted: guile

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j78cxb4ckbcacy5fq3jym8gb6cb5f19g-guile-2.2.3-dev
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j78cxb4ckbcacy5fq3jym8gb6cb5f19g-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/j78cxb4ckbcacy5fq3jym8gb6cb5f19g-guile-2.2.3-dev
checking for references to /build in /nix/store/j78cxb4ckbcacy5fq3jym8gb6cb5f19g-guile-2.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gz5f5b2jhrxarj5475n3mhj8zrxi9gg6-guile-2.2.3-info
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gz5f5b2jhrxarj5475n3mhj8zrxi9gg6-guile-2.2.3-info
checking for references to /build in /nix/store/gz5f5b2jhrxarj5475n3mhj8zrxi9gg6-guile-2.2.3-info...
/nix/store/13ishxp28fl4yrggsrdfyn8bwwyc2hl6-guile-2.2.3
```
