From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.0 -> 0.5.1
Date: Wed, 23 May 2018 04:36:40 +0000
Message-ID: <40957.c391217674@nixpkgs.nixlore.dev>
In-Reply-To: <40957@nixpkgs.nixlore.dev>
References: <40957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40957#issuecomment-391217674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40957&attempt_id=a825f622-d8ef-4c22-a9f2-a825b14b20b4)

Attempted: qjackctl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qjc9dylqnpy4w1v0q4qn6mgrbla0avbi-qjackctl-0.5.1
shrinking /nix/store/qjc9dylqnpy4w1v0q4qn6mgrbla0avbi-qjackctl-0.5.1/bin/qjackctl
gzipping man pages under /nix/store/qjc9dylqnpy4w1v0q4qn6mgrbla0avbi-qjackctl-0.5.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qjc9dylqnpy4w1v0q4qn6mgrbla0avbi-qjackctl-0.5.1/bin
patching script interpreter paths in /nix/store/qjc9dylqnpy4w1v0q4qn6mgrbla0avbi-qjackctl-0.5.1
checking for references to /build in /nix/store/qjc9dylqnpy4w1v0q4qn6mgrbla0avbi-qjackctl-0.5.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/qjc9dylqnpy4w1v0q4qn6mgrbla0avbi-qjackctl-0.5.1
```
