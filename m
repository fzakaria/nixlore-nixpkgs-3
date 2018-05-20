From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: init at 3.4.6
Date: Sun, 20 May 2018 01:33:29 +0000
Message-ID: <40742.c390451155@nixpkgs.nixlore.dev>
In-Reply-To: <40742@nixpkgs.nixlore.dev>
References: <40742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40742#issuecomment-390451155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40742&attempt_id=e460afe3-2a17-432a-bcd8-fa5a1d79dbb5)

Attempted: antibody

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pai3qz5z914pbq8n2ir82jhhwrlgh0yd-antibody-3.4.6-bin/bin
patching script interpreter paths in /nix/store/pai3qz5z914pbq8n2ir82jhhwrlgh0yd-antibody-3.4.6-bin
checking for references to /build in /nix/store/pai3qz5z914pbq8n2ir82jhhwrlgh0yd-antibody-3.4.6-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/xx98pjdfcxpv9bjrqszqkqbbrw877n7i-antibody-3.4.6
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xx98pjdfcxpv9bjrqszqkqbbrw877n7i-antibody-3.4.6
/nix/store/xx98pjdfcxpv9bjrqszqkqbbrw877n7i-antibody-3.4.6/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xx98pjdfcxpv9bjrqszqkqbbrw877n7i-antibody-3.4.6...
/nix/store/pai3qz5z914pbq8n2ir82jhhwrlgh0yd-antibody-3.4.6-bin
```
