From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo: Do not make install in cargo
Date: Wed, 11 Jan 2017 10:05:24 +0000
Message-ID: <21799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21799
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo is already a cargo package, so why not build it with cargo
and safe us the special cases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21799
base-commit: 5746eec9fd8b0180b11a3bb7bde109d4c9217a6d
