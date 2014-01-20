From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge clang and gcc wrappers
Date: Mon, 20 Jan 2014 06:15:51 +0000
Message-ID: <1554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1554
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently gcc and clang are wrapped in almost identical fashions, with only minor differences and a lot of duplication. We should merge these, with any necessary divergence being built on top of a common base. Waiting for stdenv-updates.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1554
