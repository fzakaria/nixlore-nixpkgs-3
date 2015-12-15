From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zip: fixed build phase (i.e. unicode support)
Date: Tue, 15 Dec 2015 10:10:35 +0000
Message-ID: <11736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11736
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 The build did not use the current build infrastructure correctly. As a
 consequence zip lacked support for unicode and 64bit files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11736
base-commit: 46905425cfcfd29da9f5bf17ae5917d3cf83f0d6
