From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.callPackages(With): guard against a repeated mistake
Date: Wed, 04 Mar 2020 11:04:49 +0000
Message-ID: <81713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81713
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example see the parent commit.

I tried some 8-second evaluation tasks on nixpkgs on this commit and its parent, and the performance impact didn't seem measurable (only a tiny bit more memory).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81713
base-commit: fd04c3afbbd6dee3d2ac68c074ac58c9d62b2bb8
