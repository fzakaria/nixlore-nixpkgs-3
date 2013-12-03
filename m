From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Break mumble into client and server components
Date: Tue, 03 Dec 2013 02:17:08 +0000
Message-ID: <1321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1321
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the mumble derivation builds both the client and the server at the same time. This patch breaks apart the two components into separate derivations as well as updates dependent packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1321
base-commit: 35e47a4a476ab9487f9640970d8ddca9b163dcd3
