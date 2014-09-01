From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [don't merge] icedtea7: Update from 2.4.7 -> 2.5.2
Date: Mon, 01 Sep 2014 16:32:36 +0000
Message-ID: <3923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3923
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to compile but the build still fails with this status:

`Failed: cycle detected in the references of `/nix/store/a4s9aqm45il2620839slgz46nv15637f-icedtea7-2.5.2'`

Any idea what this could be or how to fix it?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3923
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
