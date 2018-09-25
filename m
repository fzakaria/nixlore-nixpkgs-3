From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] musl: pick upstream fixes and improvements
Date: Tue, 25 Sep 2018 05:15:35 +0000
Message-ID: <47308.c424209790@nixpkgs.nixlore.dev>
In-Reply-To: <47308@nixpkgs.nixlore.dev>
References: <47308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47308#issuecomment-424209790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47308&attempt_id=894b4818-7f68-4f0a-beff-a5f16180d358)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gjgvr7m6k8rlvwsmrjqaz7q42a82bd9c-musl-1.1.20-dev
patching script interpreter paths in /nix/store/gjgvr7m6k8rlvwsmrjqaz7q42a82bd9c-musl-1.1.20-dev
/nix/store/gjgvr7m6k8rlvwsmrjqaz7q42a82bd9c-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/gjgvr7m6k8rlvwsmrjqaz7q42a82bd9c-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/gjgvr7m6k8rlvwsmrjqaz7q42a82bd9c-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gjgvr7m6k8rlvwsmrjqaz7q42a82bd9c-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/y5g75az8cirknbjivymzck81mg8dgbr5-musl-1.1.20-debug
patching script interpreter paths in /nix/store/y5g75az8cirknbjivymzck81mg8dgbr5-musl-1.1.20-debug
checking for references to /build in /nix/store/y5g75az8cirknbjivymzck81mg8dgbr5-musl-1.1.20-debug...
/nix/store/34lwq1sp4rbrll9mclayy72m5dqhi57s-musl-1.1.20
```
