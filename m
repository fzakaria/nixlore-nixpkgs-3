From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abduco: refactor (compile on darwin)
Date: Fri, 21 Sep 2018 18:07:01 +0000
Message-ID: <47124.c423624543@nixpkgs.nixlore.dev>
In-Reply-To: <47124@nixpkgs.nixlore.dev>
References: <47124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47124#issuecomment-423624543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47124&attempt_id=62f4f7e4-7ec6-48d7-9c44-15355505a798)

Attempted: abduco

Partial log (click to expand)
```
installing
stripping executable
installing executable file to /nix/store/z4v3q5f0jx77fbwm4qy80kmzk1qdpl45-abduco-0.6/bin
installing manual page to /nix/store/z4v3q5f0jx77fbwm4qy80kmzk1qdpl45-abduco-0.6/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/z4v3q5f0jx77fbwm4qy80kmzk1qdpl45-abduco-0.6/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4v3q5f0jx77fbwm4qy80kmzk1qdpl45-abduco-0.6/bin
patching script interpreter paths in /nix/store/z4v3q5f0jx77fbwm4qy80kmzk1qdpl45-abduco-0.6
/nix/store/z4v3q5f0jx77fbwm4qy80kmzk1qdpl45-abduco-0.6
```
