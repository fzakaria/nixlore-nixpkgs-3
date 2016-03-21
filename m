From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goPackages: rename "date" to "version"
Date: Mon, 21 Mar 2016 01:27:25 +0000
Message-ID: <14098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14098
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several goPackages with a `version` argument that is not currently used. And some put their semantic version in `date` to make it part of derivative name.

This PR renames "date" to "version" to make `buildFromGitHub` more consistent.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14098
base-commit: 9d629f52c8af151dc8f6ab4d5f347699bd1eea2a
