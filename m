From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1138 -> 0.8.1209
Date: Wed, 04 Jul 2018 06:36:42 +0000
Message-ID: <42999.c402378352@nixpkgs.nixlore.dev>
In-Reply-To: <42999@nixpkgs.nixlore.dev>
References: <42999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42999#issuecomment-402378352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42999&attempt_id=779be115-bcc7-4e7a-a249-77570fde5b8f)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4r0ff2x3vi9jkp198ah0hc5gg65yd3vn-jackett-0.8.1209/bin
patching script interpreter paths in /nix/store/4r0ff2x3vi9jkp198ah0hc5gg65yd3vn-jackett-0.8.1209
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/4r0ff2x3vi9jkp198ah0hc5gg65yd3vn-jackett-0.8.1209/share/jackett-0.8.1209/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/4r0ff2x3vi9jkp198ah0hc5gg65yd3vn-jackett-0.8.1209
```
