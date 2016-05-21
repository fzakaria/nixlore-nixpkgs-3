From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove systemd shell aliases
Date: Sat, 21 May 2016 17:33:57 +0000
Message-ID: <15598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15598
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These shell aliases are likely to clash with other commands. See #15596 for example, where `status` replaces a builtin command and causes lots of problems in the fish shell library.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15598
base-commit: 3a1beb6347799a8d8f3290a6158b2d5249c7ecb8
