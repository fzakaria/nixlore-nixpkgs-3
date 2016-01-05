From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Remove version update checks in Calibre and Anki
Date: Tue, 05 Jan 2016 20:48:49 +0000
Message-ID: <12165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12165
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These update checks cause unnecessary nagging since they kind of assume you run the programs outside the control of a package manager.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12165
base-commit: e5972f309498906e346cbefd6f08fbbb6f1bf982
