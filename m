From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Added package libvmaf.
Date: Tue, 08 Oct 2019 01:15:24 +0000
Message-ID: <70692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

VMAF is netflix's video quality scoring library. 
FFmpeg supports it as a build option. This is the first of two PR - the 2nd being of course for FFmpeg itself.

###### Things done

Created package file. Tested on Linux (Ubuntu). It's a standard build though, nothing fancy here.

Nothing pre-existing depends on this package, but I've tested of course that FFmpeg builds with it when the relevant option is enabled.

Added myself as a maintainer.

Followed the contribution guide as best as I could.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70692
base-commit: 03ba73585671d6fea85411eee874e3287ec76435
