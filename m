From: "shdpl" <shdpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: create dataDir on PreStart
Date: Tue, 24 Jan 2017 21:08:02 +0000
Message-ID: <22112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22112
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Syncthing service fails on new deployment as configured directory had to be manually created

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22112
base-commit: c9d5e5b34b734361c057a9415b80e0548eaedb3e
