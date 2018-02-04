From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grobi: init at 0.3.0
Date: Sun, 04 Feb 2018 08:04:29 +0000
Message-ID: <34567.c362888636@nixpkgs.nixlore.dev>
In-Reply-To: <34567@nixpkgs.nixlore.dev>
References: <34567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34567#issuecomment-362888636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34567&attempt_id=d2b93f3c-9c6a-4c98-96c7-21199c77cafb)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqg60myhqfvyhy0r1ry2qfy8nlmsn5lc-grobi-0.3.0-bin/bin 
patching script interpreter paths in /nix/store/lqg60myhqfvyhy0r1ry2qfy8nlmsn5lc-grobi-0.3.0-bin
checking for references to /tmp/nix-build-grobi-0.3.0.drv-0 in /nix/store/lqg60myhqfvyhy0r1ry2qfy8nlmsn5lc-grobi-0.3.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/9w6xpm6dcfj7g42w7xz78lxpg3w7nwff-grobi-0.3.0
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9w6xpm6dcfj7g42w7xz78lxpg3w7nwff-grobi-0.3.0
/nix/store/9w6xpm6dcfj7g42w7xz78lxpg3w7nwff-grobi-0.3.0/share/go/src/github.com/fd0/grobi/vendor/github.com/jessevdk/go-flags/check_crosscompile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-grobi-0.3.0.drv-0 in /nix/store/9w6xpm6dcfj7g42w7xz78lxpg3w7nwff-grobi-0.3.0...
/nix/store/lqg60myhqfvyhy0r1ry2qfy8nlmsn5lc-grobi-0.3.0-bin
```
