From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell/ghcjs: patch Safe out of fast-logger
Date: Fri, 18 Nov 2016 15:29:39 +0000
Message-ID: <20533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20533
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parts of `fast-logger` want to be a `Safe` module, but on GHCJS `directory` is not `Trustworthy` at the moment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20533
base-commit: 247d7c88d228e26a3bfda4f157618ba858114821
