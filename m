From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Sat, 23 Apr 2016 18:22:09 +0000
Message-ID: <14866.c213799945@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-213799945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do get problems when compiling it locally:

```
[  1%] Building C object core/clib/CMakeFiles/Clib.dir/src/strlcpy.c.o
/tmp/nix-build-root-6.04.16.drv-0/root-6.04.16/core/clib/src/strlcpy.c:19:54: fatal error: RConfig.h: No such file or directory
compilation terminated.
core/clib/CMakeFiles/Clib.dir/build.make:62: recipe for target 'core/clib/CMakeFiles/Clib.dir/src/strlcpy.c.o' failed
```
