From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-file-transfer: support darwin via osxfuse?
Date: Tue, 30 Apr 2019 15:00:19 +0000
Message-ID: <60495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60495
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408551900_ in #44017, android-file-transfer (pkgs/tools/filesystems/android-file-transfer/default.nix) was not set to platform unix because darwin builds failed due to the lack of fuse, and osxfuse wasn't packaged yet. 

I noticed that osxfuse (pkgs/os-specific/darwin/osxfuse/default.nix) seems to have been merged several days ago in #53863, so darwin may now be supportable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60495
