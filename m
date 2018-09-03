From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] set passthru in extendDerivation
Date: Mon, 03 Sep 2018 11:28:17 +0000
Message-ID: <45972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45972
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #45933

I've only tested using the test cases in that issue, I'm hoping someone more familiar with this code can easily tell me if this is (a) fine or (b) a terrible idea for some reason :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45972
base-commit: 185f0015f230a26bbd1fdea156e5ea6fbb2f288a
