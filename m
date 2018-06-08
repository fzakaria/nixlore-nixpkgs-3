From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.22.5 -> 0.22.6
Date: Fri, 08 Jun 2018 08:39:59 +0000
Message-ID: <41634.c395692182@nixpkgs.nixlore.dev>
In-Reply-To: <41634@nixpkgs.nixlore.dev>
References: <41634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41634#issuecomment-395692182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41634&attempt_id=0cb68256-dd77-4405-a605-3105f331e14e)

Attempted: ponyc, pony-stable

Partial log (click to expand)
```
cp build/release/stable /nix/store/frfasbzln0mkawxbqnaww735zvfy2yhz-pony-stable-0.1.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/frfasbzln0mkawxbqnaww735zvfy2yhz-pony-stable-0.1.2
shrinking /nix/store/frfasbzln0mkawxbqnaww735zvfy2yhz-pony-stable-0.1.2/bin/stable
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frfasbzln0mkawxbqnaww735zvfy2yhz-pony-stable-0.1.2/bin
patching script interpreter paths in /nix/store/frfasbzln0mkawxbqnaww735zvfy2yhz-pony-stable-0.1.2
checking for references to /build in /nix/store/frfasbzln0mkawxbqnaww735zvfy2yhz-pony-stable-0.1.2...
/nix/store/a27irnv038650095n1ckdwjw6pqwkziv-ponyc-0.22.6
/nix/store/frfasbzln0mkawxbqnaww735zvfy2yhz-pony-stable-0.1.2
```
