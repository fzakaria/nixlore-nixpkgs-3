From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.19 -> 7.1.20
Date: Sun, 29 Jul 2018 20:54:08 +0000
Message-ID: <44211.c408705180@nixpkgs.nixlore.dev>
In-Reply-To: <44211@nixpkgs.nixlore.dev>
References: <44211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44211#issuecomment-408705180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44211&attempt_id=d3141131-acd7-44e0-aa3f-b94cea1b8880)

Attempted: php71

Partial log (click to expand)
```
/nix/store/ir2mvmhgm4nnvqwax4lp7sknbg8i31qz-php-7.1.20/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/ir2mvmhgm4nnvqwax4lp7sknbg8i31qz-php-7.1.20/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/ir2mvmhgm4nnvqwax4lp7sknbg8i31qz-php-7.1.20/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ir2mvmhgm4nnvqwax4lp7sknbg8i31qz-php-7.1.20...
moving /nix/store/ir2mvmhgm4nnvqwax4lp7sknbg8i31qz-php-7.1.20/sbin/* to /nix/store/ir2mvmhgm4nnvqwax4lp7sknbg8i31qz-php-7.1.20/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/bn0sysly1gd5qww3kwplwmr5n43sapq8-php-7.1.20-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bn0sysly1gd5qww3kwplwmr5n43sapq8-php-7.1.20-dev
checking for references to /build in /nix/store/bn0sysly1gd5qww3kwplwmr5n43sapq8-php-7.1.20-dev...
/nix/store/ir2mvmhgm4nnvqwax4lp7sknbg8i31qz-php-7.1.20
```
