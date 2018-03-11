From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0rc4 -> 1.0.0rc5
Date: Sun, 11 Mar 2018 20:52:00 +0000
Message-ID: <36455.c372148079@nixpkgs.nixlore.dev>
In-Reply-To: <36455@nixpkgs.nixlore.dev>
References: <36455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36455#issuecomment-372148079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36455&attempt_id=e891c2e2-87a8-4ca4-a708-69044fb59208)

Attempted: runc

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1ypawm430s1zy8a5zhpmzlbd0jn35h3-runc-1.0.0-rc5/bin 
patching script interpreter paths in /nix/store/i1ypawm430s1zy8a5zhpmzlbd0jn35h3-runc-1.0.0-rc5
checking for references to /tmp/nix-build-runc-1.0.0-rc5.drv-0 in /nix/store/i1ypawm430s1zy8a5zhpmzlbd0jn35h3-runc-1.0.0-rc5...
shrinking RPATHs of ELF executables and libraries in /nix/store/i3q190rli1cv8bc7kqbzwffv4fjc766b-runc-1.0.0-rc5-man
gzipping man pages under /nix/store/i3q190rli1cv8bc7kqbzwffv4fjc766b-runc-1.0.0-rc5-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/i3q190rli1cv8bc7kqbzwffv4fjc766b-runc-1.0.0-rc5-man
checking for references to /tmp/nix-build-runc-1.0.0-rc5.drv-0 in /nix/store/i3q190rli1cv8bc7kqbzwffv4fjc766b-runc-1.0.0-rc5-man...
/nix/store/i1ypawm430s1zy8a5zhpmzlbd0jn35h3-runc-1.0.0-rc5
```
