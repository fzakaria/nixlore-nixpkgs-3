From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eschalot: init at 2018-01-19
Date: Fri, 09 Feb 2018 18:47:50 +0000
Message-ID: <34773.c364522617@nixpkgs.nixlore.dev>
In-Reply-To: <34773@nixpkgs.nixlore.dev>
References: <34773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34773#issuecomment-364522617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34773&attempt_id=585266bb-c963-4e65-921a-67a60dcec1b5)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gz6cpnqra0ifvzwb4ndb2w1lps96pxl5-eschalot-2018-01-19
shrinking /nix/store/gz6cpnqra0ifvzwb4ndb2w1lps96pxl5-eschalot-2018-01-19/bin/worgen
shrinking /nix/store/gz6cpnqra0ifvzwb4ndb2w1lps96pxl5-eschalot-2018-01-19/bin/eschalot
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz6cpnqra0ifvzwb4ndb2w1lps96pxl5-eschalot-2018-01-19/bin 
patching script interpreter paths in /nix/store/gz6cpnqra0ifvzwb4ndb2w1lps96pxl5-eschalot-2018-01-19
checking for references to /tmp/nix-build-eschalot-2018-01-19.drv-0 in /nix/store/gz6cpnqra0ifvzwb4ndb2w1lps96pxl5-eschalot-2018-01-19...
/nix/store/gz6cpnqra0ifvzwb4ndb2w1lps96pxl5-eschalot-2018-01-19
```
