From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strace: add stack trace support
Date: Wed, 21 Oct 2015 15:42:02 +0000
Message-ID: <10515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10515
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace command has option "-k" (print the execution stack trace) which is available only when strace is built with "--with-libunwind". Added this as possible option to configure step and made it enabled by default. Tested it locally.

CC maintainers: @mornfall @geerds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10515
base-commit: f15420b0fe28e35a18aab348bbccdecef19e58c8
