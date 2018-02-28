From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uid_wrapper: 1.2.0 -> 1.2.4
Date: Wed, 28 Feb 2018 04:57:36 +0000
Message-ID: <36074.c369121823@nixpkgs.nixlore.dev>
In-Reply-To: <36074@nixpkgs.nixlore.dev>
References: <36074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36074#issuecomment-369121823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36074&attempt_id=dfd695ed-112d-484c-864f-c7235c012e1b)

Partial log (click to expand)
```
-- Installing: /nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4/lib/libuid_wrapper.0.0.6.dylib
-- Installing: /nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4/lib/libuid_wrapper.0.dylib
-- Installing: /nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4/lib/libuid_wrapper.dylib
-- Installing: /nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4/share/man/man1/uid_wrapper.1
post-installation fixup
gzipping man pages under /nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4/lib
patching script interpreter paths in /nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4
/nix/store/y2xracdbb82msf4x5lkzcn9r6vww5498-uid_wrapper-1.2.4
```
