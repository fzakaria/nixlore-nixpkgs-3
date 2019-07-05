From: "OpenSourceAnarchist" <OpenSourceAnarchist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: SVPManager
Date: Fri, 05 Jul 2019 12:48:31 +0000
Message-ID: <64344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64344
X-GitHub-Login: OpenSourceAnarchist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

All the components to successfully use SVP (SmoothVideoPlayer) appear to be included in Nix/NixOS. Using libsvpflow and vapoursynth (or mpv compiled with vapoursynth support) works, but I would like to use SVPManager itself for having a GUI to configure SVP parameters. It is non-free software but the license is a little ambiguous. Pinging @rnhmjoj because I believe he uses SVP on NixOS.

Using the binary from the Download page results in an error. It will probably work OOTB with patchELF, but I don't have the skill or knowledge to write by own derivation to test.

Note: The developer supports the ideals of GNU/Linux and specifically makes the Linux version available for free with no features restricted. Thus, the only restriction is that it uses a custom license that does not allow alteration of the source code, but does permit redistribution and non-commercial use.

Links:
https://www.svp-team.com/wiki/Main_Page
https://www.svp-team.com/wiki/SVP:Linux
http://www.svp-team.com/files/svp4-latest.php?linux
https://aur.archlinux.org/packages/svp/
https://aur.archlinux.org/cgit/aur.git/tree/?h=svp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64344
