From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellng: Compile Setup.hs with core packages
Date: Mon, 12 Jan 2015 18:27:35 +0000
Message-ID: <5731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5731
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, overriding a core package that Cabal depends on (like
'directory') fails.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5731
base-commit: 757071af5bd1bf2563748be38f6248d0effa5fcc
