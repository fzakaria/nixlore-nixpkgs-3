From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 1.9.2 -> 1.9.3
Date: Wed, 08 Aug 2018 03:59:59 +0000
Message-ID: <44662.c411277071@nixpkgs.nixlore.dev>
In-Reply-To: <44662@nixpkgs.nixlore.dev>
References: <44662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44662#issuecomment-411277071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44662&attempt_id=462bafaa-4ad1-4a38-ac7d-28f3488507b6)

Attempted: libytnef

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3
shrinking /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3/bin/ytnef
shrinking /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3/bin/ytnefprint
shrinking /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3/lib/libytnef.so.0.0.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3/lib  /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3/bin
patching script interpreter paths in /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3
checking for references to /build in /nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3...
/nix/store/567nf8ry24x2hpm8ranz531v99af62ai-libytnef-1.9.3
```
