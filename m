From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron: 3.2.1 -> 3.3.0
Date: Mon, 26 Feb 2018 09:41:00 +0000
Message-ID: <35642.c368443074@nixpkgs.nixlore.dev>
In-Reply-To: <35642@nixpkgs.nixlore.dev>
References: <35642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35642#issuecomment-368443074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35642&attempt_id=c7edf875-e21b-4a47-a402-cb0e88bda5e9)

Partial log (click to expand)
```
shrinking /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/bin/fcrondyn
shrinking /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/bin/fcronsighup
shrinking /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/bin/fcrontab
gzipping man pages under /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/bin  /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/sbin 
patching script interpreter paths in /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0
checking for references to /tmp/nix-build-fcron-3.3.0.drv-0 in /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0...
moving /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/sbin/* to /nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0/bin
/nix/store/dmh101f0pbqggvjywh5dfgmi1i8sh3ic-fcron-3.3.0
```
