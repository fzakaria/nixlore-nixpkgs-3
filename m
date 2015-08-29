From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] prometheus-*: fixes to deal with goPackages multiple-outputs changes
Date: Sat, 29 Aug 2015 21:51:53 +0000
Message-ID: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything that uses buildGoPackage is affected by that change :(

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9539
base-commit: 1d7843784880c3d75b9d858528282b450dbd2184
