From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make cmake install shared libraries with full install names by default
Date: Tue, 31 Mar 2015 01:27:47 +0000
Message-ID: <7095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7095
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows executables to find cmake-installed shared libraries at runtime on Darwin. Addresses #6821. (repeating the PR to merge to staging)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7095
base-commit: eee9efa6da0cd33ceb3cf1be0b9734532474adc3
