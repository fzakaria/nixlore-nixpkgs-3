From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: Don't apply no-darwin-cflags
Date: Thu, 02 Jul 2015 09:12:40 +0000
Message-ID: <8597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8597
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The no-darwin-cflags patch does not apply cleanly anymore, but apparently it's also not necessary.

Fixes #8562

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8597
base-commit: afa1f5ba2220203166a1f67113370327d285b63d
