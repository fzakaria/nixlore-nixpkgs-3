From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: Propagate cabal dependencies to user env
Date: Mon, 18 Nov 2013 14:45:34 +0000
Message-ID: <1240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1240
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See issue #1230 for the discussion about this. I'm not sure whether propagating pkgconfigDepends / extraLibraries is needed?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1240
base-commit: fa9284b941cfe0ff0002d6e641096df4e04f9ac1
