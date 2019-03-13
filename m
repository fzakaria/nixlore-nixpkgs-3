From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update.nix: Allow creating commits
Date: Wed, 13 Mar 2019 23:19:25 +0000
Message-ID: <57609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we [parallelized](https://github.com/NixOS/nixpkgs/pull/50977) update.nix, the update scripts can no longer commit. This is annoying with large attrsets like `gnome3`. Adding files to index, writing a commit message header (`pname: old → new`) is a lot of automatable effort.

Ideally, the script would even allow to create squash commits when new version is released before the branch is merged to master.

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57609
