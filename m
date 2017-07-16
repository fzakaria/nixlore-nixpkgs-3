From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handling hunter package manager
Date: Sun, 16 Jul 2017 19:13:56 +0000
Message-ID: <27431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27431
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have come across a [program](https://github.com/Genoil/cpp-ethereum) using the [hunter](https://docs.hunter.sh/en/latest/) package manager and I have no idea how to package it. Hunter is designed to [ignore](https://docs.hunter.sh/en/latest/faq/interaction-with-other-package-managers.html) any system-installed package and instead fetch them on its own.

it seem no hunter program has been package in nixpkgs before.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27431
