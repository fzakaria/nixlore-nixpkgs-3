From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.886 -> 0.8.929
Date: Mon, 30 Apr 2018 22:13:25 +0000
Message-ID: <39763.c385544661@nixpkgs.nixlore.dev>
In-Reply-To: <39763@nixpkgs.nixlore.dev>
References: <39763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39763#issuecomment-385544661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39763&attempt_id=9c431d2c-f3e0-4a20-81dd-b3c8aba86fbe)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/650ymscgjgvc8ja0w9iiafcnsgycm42d-jackett-0.8.929/bin
patching script interpreter paths in /nix/store/650ymscgjgvc8ja0w9iiafcnsgycm42d-jackett-0.8.929
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/650ymscgjgvc8ja0w9iiafcnsgycm42d-jackett-0.8.929/share/jackett-0.8.929/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/650ymscgjgvc8ja0w9iiafcnsgycm42d-jackett-0.8.929
```
