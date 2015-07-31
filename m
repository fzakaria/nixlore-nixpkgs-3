From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] notmuch: fix gpg path in notmuch-config.c
Date: Fri, 31 Jul 2015 01:56:10 +0000
Message-ID: <9057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9057
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes errors when attempting to decrypt an encrypted message.
I'm not sure that `crypto.c` needs to be patched after this, since this setting
should propagate there, but let's play it safe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9057
base-commit: f12065cba6f190289084e973b4a150c05df1bacb
