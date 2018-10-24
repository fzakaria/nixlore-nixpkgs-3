From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: support opening urls under wayland
Date: Wed, 24 Oct 2018 08:54:08 +0000
Message-ID: <48641.c432571892@nixpkgs.nixlore.dev>
In-Reply-To: <48641@nixpkgs.nixlore.dev>
References: <48641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48641#issuecomment-432571892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48641&attempt_id=41ce0c44-d5aa-409c-bfb9-4fdcfafb0606)

Attempted: mytetra

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/481qgwn5pjksq6j1cvj7f8nlysalxnsm-mytetra-1.43.27
shrinking /nix/store/481qgwn5pjksq6j1cvj7f8nlysalxnsm-mytetra-1.43.27/bin/mytetra
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/481qgwn5pjksq6j1cvj7f8nlysalxnsm-mytetra-1.43.27/bin
patching script interpreter paths in /nix/store/481qgwn5pjksq6j1cvj7f8nlysalxnsm-mytetra-1.43.27
checking for references to /build in /nix/store/481qgwn5pjksq6j1cvj7f8nlysalxnsm-mytetra-1.43.27...
postPatchMkspecs
postPatchMkspecs
/nix/store/481qgwn5pjksq6j1cvj7f8nlysalxnsm-mytetra-1.43.27
```
