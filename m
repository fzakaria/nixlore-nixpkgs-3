From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make Go packages work with nix-shell
Date: Mon, 16 May 2016 03:40:48 +0000
Message-ID: <15490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15490
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go projects currently don't work with `nix-shell` because the source for the project never gets added to `$GOPATH`. This adds a shell hook to do that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15490
base-commit: f7ec37f3e8d25ecb0d1d83f559db404aa0faf3e1
