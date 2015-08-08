From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purescript test are broken
Date: Sat, 08 Aug 2015 13:47:23 +0000
Message-ID: <9167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9167
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at https://github.com/purescript/purescript/blob/v0.7.2/tests/Main.hs#L244
`callProcess "npm" ["install"]` will not find the package.json under tests/support

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9167
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
