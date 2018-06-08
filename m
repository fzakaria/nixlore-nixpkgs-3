From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ihaskell: Do not unset $PATH in the wrapper
Date: Fri, 08 Jun 2018 14:35:40 +0000
Message-ID: <41699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41699
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is no specific reason to unset `$PATH` then it’s probably better not to unset it.
This PR fixes browser auto-start on macOS (which needs `osascript`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41699
base-commit: f445339d2cb10a00558278df24ea7605a2c06f44
