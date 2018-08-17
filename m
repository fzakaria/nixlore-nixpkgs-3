From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghp-import: 0.4.1 -> 0.5.5
Date: Fri, 17 Aug 2018 10:26:52 +0000
Message-ID: <45233.c413824469@nixpkgs.nixlore.dev>
In-Reply-To: <45233@nixpkgs.nixlore.dev>
References: <45233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45233#issuecomment-413824469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45233&attempt_id=91d4b761-82cd-4f33-a636-675744f30761)

Attempted: ghp-import

Partial log (click to expand)
```
Successfully installed ghp-import-0.5.5
/build/ghp-import-0.5.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cy65msm90rf3q47gfwx2ljv3b0ii237r-ghp-import-0.5.5
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cy65msm90rf3q47gfwx2ljv3b0ii237r-ghp-import-0.5.5/lib  /nix/store/cy65msm90rf3q47gfwx2ljv3b0ii237r-ghp-import-0.5.5/bin
patching script interpreter paths in /nix/store/cy65msm90rf3q47gfwx2ljv3b0ii237r-ghp-import-0.5.5
checking for references to /build in /nix/store/cy65msm90rf3q47gfwx2ljv3b0ii237r-ghp-import-0.5.5...
wrapping `/nix/store/cy65msm90rf3q47gfwx2ljv3b0ii237r-ghp-import-0.5.5/bin/ghp-import'...
/nix/store/cy65msm90rf3q47gfwx2ljv3b0ii237r-ghp-import-0.5.5
```
