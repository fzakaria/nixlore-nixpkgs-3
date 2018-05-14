From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior: install zsh completion
Date: Mon, 14 May 2018 10:41:07 +0000
Message-ID: <40454.c388773827@nixpkgs.nixlore.dev>
In-Reply-To: <40454@nixpkgs.nixlore.dev>
References: <40454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40454#issuecomment-388773827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40454&attempt_id=a4aad15e-b531-4c39-9fc1-f326c04d1571)

Attempted: taskwarrior

Partial log (click to expand)
```
-- Installing: /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1/share/doc/task/scripts/hooks/on-exit
-- Installing: /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1/share/doc/task/scripts/hooks/on-exit.shadow-file
-- Installing: /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1/share/doc/task/scripts/add-ons
-- Installing: /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1/share/doc/task/scripts/add-ons/update-holidays.pl
-- Installing: /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1/share/doc/task/scripts/add-ons/README
post-installation fixup
gzipping man pages under /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1/bin
patching script interpreter paths in /nix/store/k9vgcq361ayrv6a2qwzn8r0d3jjiyr8j-taskwarrior-2.5.1
```
