From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add setFunctionArgs lib function.
Date: Wed, 31 Jan 2018 19:22:29 +0000
Message-ID: <34466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34466
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things, this will allow *2nix tools to output plain data
while still being composable with the traditional
callPackage/.override interfaces.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34466
base-commit: 0d7a0d7572d35526ddf34b6d011b7b88a8904b36
