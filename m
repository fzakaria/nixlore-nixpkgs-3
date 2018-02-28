From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svn2git: 2.3.2 -> 2.4.0
Date: Wed, 28 Feb 2018 04:27:25 +0000
Message-ID: <36040.c369117800@nixpkgs.nixlore.dev>
In-Reply-To: <36040@nixpkgs.nixlore.dev>
References: <36040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36040#issuecomment-369117800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36040&attempt_id=36f02a75-6dd4-4316-99fe-1971dd4fbb8f)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zyvza6zasri7wnx6k92d7wb7shn66kxr-svn2git-2.4.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zyvza6zasri7wnx6k92d7wb7shn66kxr-svn2git-2.4.0/lib  /nix/store/zyvza6zasri7wnx6k92d7wb7shn66kxr-svn2git-2.4.0/bin 
patching script interpreter paths in /nix/store/zyvza6zasri7wnx6k92d7wb7shn66kxr-svn2git-2.4.0
checking for references to /tmp/nix-build-svn2git-2.4.0.drv-0 in /nix/store/zyvza6zasri7wnx6k92d7wb7shn66kxr-svn2git-2.4.0...
/nix/store/zyvza6zasri7wnx6k92d7wb7shn66kxr-svn2git-2.4.0
```
