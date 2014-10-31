From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Support bcache volumes in initrd
Date: Fri, 31 Oct 2014 02:00:09 +0000
Message-ID: <4742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for registering bcache volumes on demand using udev. To minimize amount of things added to initrd this also changes udev rule provided by bcache-tools to have lesser dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4742
base-commit: 5d2b3ff8cf16495f8a5beabe07224d500be2eed1
