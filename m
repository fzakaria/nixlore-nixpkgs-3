From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv-3.x: link to ippicv before configuring
Date: Sat, 22 Oct 2016 16:54:27 +0000
Message-ID: <19774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19774
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this ippicv gets downloaded each time opencv gets build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19774
base-commit: a3989b87df42e21cb4f23ccc26bc0c5572f969d0
