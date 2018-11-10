From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.1 -> 1.2
Date: Sat, 10 Nov 2018 04:17:02 +0000
Message-ID: <50119.c437556915@nixpkgs.nixlore.dev>
In-Reply-To: <50119@nixpkgs.nixlore.dev>
References: <50119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50119#issuecomment-437556915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50119&attempt_id=00be7a43-2261-412a-b26e-8bff9263c746)

Attempted: earlyoom

Partial log (click to expand)
```
pandoc is not installed, skipping earlyoom.1 manpage generation
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h4bn24m920plmyv6cks7cr4f7lsly0jz-earlyoom-1.2
shrinking /nix/store/h4bn24m920plmyv6cks7cr4f7lsly0jz-earlyoom-1.2/bin/earlyoom
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4bn24m920plmyv6cks7cr4f7lsly0jz-earlyoom-1.2/bin
patching script interpreter paths in /nix/store/h4bn24m920plmyv6cks7cr4f7lsly0jz-earlyoom-1.2
checking for references to /build in /nix/store/h4bn24m920plmyv6cks7cr4f7lsly0jz-earlyoom-1.2...
/nix/store/h4bn24m920plmyv6cks7cr4f7lsly0jz-earlyoom-1.2
```
