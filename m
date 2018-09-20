From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.160 -> 0.10.198
Date: Thu, 20 Sep 2018 18:22:30 +0000
Message-ID: <47026.c423284489@nixpkgs.nixlore.dev>
In-Reply-To: <47026@nixpkgs.nixlore.dev>
References: <47026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47026#issuecomment-423284489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47026&attempt_id=07d7857a-dda3-4971-8f76-4a16ba304d7b)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxdcsy7zmd0h19qprap3h78mjic0ssl6-jackett-0.10.198/bin
patching script interpreter paths in /nix/store/rxdcsy7zmd0h19qprap3h78mjic0ssl6-jackett-0.10.198
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/rxdcsy7zmd0h19qprap3h78mjic0ssl6-jackett-0.10.198/share/jackett-0.10.198/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/rxdcsy7zmd0h19qprap3h78mjic0ssl6-jackett-0.10.198
```
