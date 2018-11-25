From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.9 -> 1.6.0
Date: Sun, 25 Nov 2018 09:33:16 +0000
Message-ID: <50068.c441427225@nixpkgs.nixlore.dev>
In-Reply-To: <50068@nixpkgs.nixlore.dev>
References: <50068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50068#issuecomment-441427225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50068&attempt_id=a652e63d-7a02-4a2f-bdc8-b69ad490e8a6)

Attempted: interception-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1
shrinking /nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1/bin/udevmon
shrinking /nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1/bin/intercept
shrinking /nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1/bin/uinput
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1/bin
patching script interpreter paths in /nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1
checking for references to /build/ in /nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1...
/nix/store/lziv29kvwilxm6ach17wwasi3pz5nzy3-interception-tools-0.1.1
```
