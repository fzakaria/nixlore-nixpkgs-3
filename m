From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.5.0 -> 1.6.0
Date: Thu, 15 Mar 2018 06:10:22 +0000
Message-ID: <37069.c373271208@nixpkgs.nixlore.dev>
In-Reply-To: <37069@nixpkgs.nixlore.dev>
References: <37069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37069#issuecomment-373271208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37069&attempt_id=d001343c-64c4-4f12-adf5-023f764e856c)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0/bin/dhtchat
shrinking /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0/bin/dhtnode
shrinking /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0/bin/dhtscanner
shrinking /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0/lib  /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0/bin 
patching script interpreter paths in /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0
checking for references to /tmp/nix-build-opendht-1.6.0.drv-0 in /nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0...
/nix/store/pr77bpwm850hdynaky1yddn1czy2rwx7-opendht-1.6.0
```
