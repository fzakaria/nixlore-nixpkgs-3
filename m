From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.20 -> 4.1.21
Date: Thu, 17 May 2018 11:20:01 +0000
Message-ID: <40656.c389832681@nixpkgs.nixlore.dev>
In-Reply-To: <40656@nixpkgs.nixlore.dev>
References: <40656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40656#issuecomment-389832681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40656&attempt_id=e678416b-9636-4884-b23f-8dbae2b4684b)

Attempted: nsd

Partial log (click to expand)
```
shrinking /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21/sbin/nsd-checkconf
shrinking /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21/sbin/nsd
gzipping man pages under /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21/sbin
patching script interpreter paths in /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21
/nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21...
moving /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21/sbin/* to /nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21/bin
/nix/store/82dy89zvf81n12n5qvyxhk6kzp15lqfk-nsd-4.1.21
```
