From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make cmake install shared libraries with full install names by default
Date: Mon, 23 Mar 2015 12:58:35 +0000
Message-ID: <6947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6947
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows executables to find cmake-installed shared libraries at runtime on Darwin. Addresses #6821.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6947
base-commit: 433d30b87728313556d8f4d61728e0b9a51063d4
