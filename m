From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable old pythons' wide builds
Date: Wed, 06 May 2015 06:57:57 +0000
Message-ID: <7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7724
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to make this configurable for the user, rather than just merging this straight away. Anyhow I think that this should be the default, rather than the narrow builds.

Wide builds are the "correct" choice and won't fail at runtime. They also expose the same behavior as Python >= 3.3 . The tradeoff is obviously memory consumption.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7724
base-commit: dfaf86119e5886108737e1f04f7d9ad5fae7347f
