From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] jackett: 0.10.434 -> 0.10.471
Date: Thu, 29 Nov 2018 21:29:47 +0000
Message-ID: <51169.c443000012@nixpkgs.nixlore.dev>
In-Reply-To: <51169@nixpkgs.nixlore.dev>
References: <51169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51169#issuecomment-443000012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51169&attempt_id=b29838de-8acc-4b4f-a046-5c32d062687c)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pf2gxjk3xwdx717qm0qdhhnp5ivvfbiv-jackett-0.10.471/bin
patching script interpreter paths in /nix/store/pf2gxjk3xwdx717qm0qdhhnp5ivvfbiv-jackett-0.10.471
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/pf2gxjk3xwdx717qm0qdhhnp5ivvfbiv-jackett-0.10.471/share/jackett-0.10.471/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/pf2gxjk3xwdx717qm0qdhhnp5ivvfbiv-jackett-0.10.471
```
