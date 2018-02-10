From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-wmiplus: init at 1.64
Date: Sat, 10 Feb 2018 15:44:42 +0000
Message-ID: <34250.c364664083@nixpkgs.nixlore.dev>
In-Reply-To: <34250@nixpkgs.nixlore.dev>
References: <34250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34250#issuecomment-364664083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34250&attempt_id=d7ee6df0-9fcc-4cc7-ac32-62e7061325bd)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6v9l6x20x6qjnf8z7a31k27zbhrq3bw7-sensu-check-wmiplus-1.63
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6v9l6x20x6qjnf8z7a31k27zbhrq3bw7-sensu-check-wmiplus-1.63/bin
patching script interpreter paths in /nix/store/6v9l6x20x6qjnf8z7a31k27zbhrq3bw7-sensu-check-wmiplus-1.63
checking for references to /build in /nix/store/6v9l6x20x6qjnf8z7a31k27zbhrq3bw7-sensu-check-wmiplus-1.63...
/nix/store/6v9l6x20x6qjnf8z7a31k27zbhrq3bw7-sensu-check-wmiplus-1.63
```
