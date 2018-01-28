From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zncModules: backlog init at 2017-06-13
Date: Sun, 28 Jan 2018 23:50:52 +0000
Message-ID: <34310.r92071272@nixpkgs.nixlore.dev>
In-Reply-To: <34310@nixpkgs.nixlore.dev>
References: <34310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34310#pullrequestreview-92071272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34310)

Partial log (click to expand)
```
Building "backlog.so" for ZNC 1.6.5... [ ok ]
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9slacwi85xnrizrg3jx8fd4i876ngfyw-znc-backlog-git-2017-06-13
shrinking /nix/store/9slacwi85xnrizrg3jx8fd4i876ngfyw-znc-backlog-git-2017-06-13/lib/znc/backlog.so
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9slacwi85xnrizrg3jx8fd4i876ngfyw-znc-backlog-git-2017-06-13/lib 
patching script interpreter paths in /nix/store/9slacwi85xnrizrg3jx8fd4i876ngfyw-znc-backlog-git-2017-06-13
checking for references to /tmp/nix-build-znc-backlog-git-2017-06-13.drv-0 in /nix/store/9slacwi85xnrizrg3jx8fd4i876ngfyw-znc-backlog-git-2017-06-13...
/nix/store/9slacwi85xnrizrg3jx8fd4i876ngfyw-znc-backlog-git-2017-06-13
```
