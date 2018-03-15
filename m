From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teyjus: actually update to 2.1
Date: Thu, 15 Mar 2018 17:42:14 +0000
Message-ID: <37128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37128
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My automatic update of teyjus did not properly update it, as reported in https://github.com/NixOS/nixpkgs/pull/36702#issuecomment-373307935

Note, the binaries in this release still report 2.0-b2

https://github.com/teyjus/teyjus/issues/117 tracks asking upstream to
release versions with new version numbers.

cc @joachifm @vbgl @bcdarwin for review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37128
base-commit: f6cdd2f5f7def7c275fa81645509830ac709eb69
