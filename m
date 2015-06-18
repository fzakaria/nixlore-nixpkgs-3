From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg_utils: missing/impure runtime dependencies
Date: Thu, 18 Jun 2015 08:10:44 +0000
Message-ID: <8377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8377
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `xdg-open` script uses `which` to find executables, but `which` is not one of its dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8377
