From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.03.06 -> 18.05.08
Date: Mon, 21 May 2018 19:14:02 +0000
Message-ID: <40887.c390753588@nixpkgs.nixlore.dev>
In-Reply-To: <40887@nixpkgs.nixlore.dev>
References: <40887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40887#issuecomment-390753588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40887&attempt_id=5a2f2445-5208-411a-b93c-57f07e5f4ed0)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hb6lqxl95h7gaahsg88d24bi37k4cygd-shotcut-18.05.08
shrinking /nix/store/hb6lqxl95h7gaahsg88d24bi37k4cygd-shotcut-18.05.08/bin/.shotcut-wrapped
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hb6lqxl95h7gaahsg88d24bi37k4cygd-shotcut-18.05.08/bin
patching script interpreter paths in /nix/store/hb6lqxl95h7gaahsg88d24bi37k4cygd-shotcut-18.05.08
checking for references to /build in /nix/store/hb6lqxl95h7gaahsg88d24bi37k4cygd-shotcut-18.05.08...
postPatchMkspecs
postPatchMkspecs
/nix/store/hb6lqxl95h7gaahsg88d24bi37k4cygd-shotcut-18.05.08
```
