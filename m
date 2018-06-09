From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: init at 0.4.0
Date: Sat, 09 Jun 2018 15:57:49 +0000
Message-ID: <41726.c395979629@nixpkgs.nixlore.dev>
In-Reply-To: <41726@nixpkgs.nixlore.dev>
References: <41726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41726#issuecomment-395979629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41726&attempt_id=5acb4d4a-86dd-4a72-8995-2dd0147d0b39)

Attempted: dwm-status

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ijq62zlhqwh7p6wafyc3f07ss1diggpi-dwm-status-0.4.0
shrinking /nix/store/ijq62zlhqwh7p6wafyc3f07ss1diggpi-dwm-status-0.4.0/bin/dwm-status
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijq62zlhqwh7p6wafyc3f07ss1diggpi-dwm-status-0.4.0/bin
patching script interpreter paths in /nix/store/ijq62zlhqwh7p6wafyc3f07ss1diggpi-dwm-status-0.4.0
checking for references to /build in /nix/store/ijq62zlhqwh7p6wafyc3f07ss1diggpi-dwm-status-0.4.0...
/nix/store/ijq62zlhqwh7p6wafyc3f07ss1diggpi-dwm-status-0.4.0
```
