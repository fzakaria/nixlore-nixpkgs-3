From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1070 -> 0.8.1138
Date: Sun, 24 Jun 2018 05:12:59 +0000
Message-ID: <42492.c399730004@nixpkgs.nixlore.dev>
In-Reply-To: <42492@nixpkgs.nixlore.dev>
References: <42492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42492#issuecomment-399730004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42492&attempt_id=34b299cc-b8a8-4e66-9e4f-21f37a7e61c5)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9h59si74ladi6nsv6514x55qy43ka622-jackett-0.8.1138/bin
patching script interpreter paths in /nix/store/9h59si74ladi6nsv6514x55qy43ka622-jackett-0.8.1138
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/9h59si74ladi6nsv6514x55qy43ka622-jackett-0.8.1138/share/jackett-0.8.1138/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/9h59si74ladi6nsv6514x55qy43ka622-jackett-0.8.1138
```
