From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatrace: 0.12 -> 0.13
Date: Wed, 28 Mar 2018 14:16:35 +0000
Message-ID: <37999.c376902796@nixpkgs.nixlore.dev>
In-Reply-To: <37999@nixpkgs.nixlore.dev>
References: <37999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37999#issuecomment-376902796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37999&attempt_id=8d0b855d-c514-47b0-9377-cd01d006b9f4)

Attempted: fatrace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13
shrinking /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13/sbin/fatrace
gzipping man pages under /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13/sbin
patching script interpreter paths in /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13
/nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13/sbin/power-usage-report: interpreter directive changed from "/usr/bin/python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13...
moving /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13/sbin/* to /nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13/bin
/nix/store/hf7x7v4fzgjmcpp4fqa52dw0rdmpwgpa-fatrace-0.13
```
