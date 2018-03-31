From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.716 -> 0.8.823
Date: Sat, 31 Mar 2018 14:06:44 +0000
Message-ID: <38223.c377695466@nixpkgs.nixlore.dev>
In-Reply-To: <38223@nixpkgs.nixlore.dev>
References: <38223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38223#issuecomment-377695466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38223&attempt_id=0666fc02-ee04-415a-b301-1a8a0f20688e)

Attempted: jackett

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kwh7gb5sp7psf4b3jrdd983qkz6j83gm-jackett-0.8.823
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwh7gb5sp7psf4b3jrdd983qkz6j83gm-jackett-0.8.823/bin
patching script interpreter paths in /nix/store/kwh7gb5sp7psf4b3jrdd983qkz6j83gm-jackett-0.8.823
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/kwh7gb5sp7psf4b3jrdd983qkz6j83gm-jackett-0.8.823/share/jackett-0.8.823/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/kwh7gb5sp7psf4b3jrdd983qkz6j83gm-jackett-0.8.823...
/nix/store/kwh7gb5sp7psf4b3jrdd983qkz6j83gm-jackett-0.8.823
```
