From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.6.2 -> 4.6.3
Date: Tue, 23 Oct 2018 15:38:11 +0000
Message-ID: <48890.c432299300@nixpkgs.nixlore.dev>
In-Reply-To: <48890@nixpkgs.nixlore.dev>
References: <48890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48890#issuecomment-432299300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48890&attempt_id=5bf2ce37-06bc-4b99-b5ed-0eeee2de8511)

Attempted: sleuthkit

Partial log (click to expand)
```
shrinking /nix/store/wdfi0lf30m168rqy5d3hqz28hvrphjiy-sleuthkit-4.6.3/lib/libtsk.so.13.4.4
gzipping man pages under /nix/store/wdfi0lf30m168rqy5d3hqz28hvrphjiy-sleuthkit-4.6.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wdfi0lf30m168rqy5d3hqz28hvrphjiy-sleuthkit-4.6.3/lib  /nix/store/wdfi0lf30m168rqy5d3hqz28hvrphjiy-sleuthkit-4.6.3/bin
patching script interpreter paths in /nix/store/wdfi0lf30m168rqy5d3hqz28hvrphjiy-sleuthkit-4.6.3
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/wdfi0lf30m168rqy5d3hqz28hvrphjiy-sleuthkit-4.6.3...
```
