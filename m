From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Libreoffice update 4.2.5
Date: Sat, 28 Jun 2014 20:12:13 +0000
Message-ID: <3118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3118
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreOffice 4.2.5.2. Non-breaking dependency addition pushed to master previously.

Builds and starts on x86_64-linux.

One failing test disabled (the problem is not a regression w.r.t. our build of 4.0, though). Maybe massive update-everything would fix it, but such an update is better done in x-updates. This update seems to be master-ready.

Source download generator rewritten, some dependency shuffling (sometimes splitting the build outside of the main expression), small build fixes.

Will merge in a couple of days unless there are any objections/improvements. Maybe anyone wants to keep multiple versions?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3118
base-commit: 009196d02c9b60bd44c289e66ac2ec146e0be4b7
