From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goaccess: 1.1.1 -> 1.2
Date: Thu, 08 Mar 2018 20:26:33 +0000
Message-ID: <36561.c371613488@nixpkgs.nixlore.dev>
In-Reply-To: <36561@nixpkgs.nixlore.dev>
References: <36561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36561#issuecomment-371613488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36561&attempt_id=3d7943b6-c1b8-486a-8f4f-ffab2b50e7da)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nify4rsvfsn7fbiq1c30060mr3386sz4-goaccess-1.2
shrinking /nix/store/nify4rsvfsn7fbiq1c30060mr3386sz4-goaccess-1.2/bin/goaccess
gzipping man pages under /nix/store/nify4rsvfsn7fbiq1c30060mr3386sz4-goaccess-1.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nify4rsvfsn7fbiq1c30060mr3386sz4-goaccess-1.2/bin 
patching script interpreter paths in /nix/store/nify4rsvfsn7fbiq1c30060mr3386sz4-goaccess-1.2
checking for references to /tmp/nix-build-goaccess-1.2.drv-0 in /nix/store/nify4rsvfsn7fbiq1c30060mr3386sz4-goaccess-1.2...
/nix/store/nify4rsvfsn7fbiq1c30060mr3386sz4-goaccess-1.2
```
