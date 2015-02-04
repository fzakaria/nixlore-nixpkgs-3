From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Reduce size of tradcpp derivation.
Date: Wed, 04 Feb 2015 12:36:14 +0000
Message-ID: <6140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6140
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate configure using autoconf instead of including it in the patch.

This reduces the size of the derivation considerably, following:

https://github.com/joelteon/nixpkgs/pull/15#issuecomment-72373042

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6140
base-commit: d75a91ef1e4f2a9ea768e4a775907a8dff151c0b
