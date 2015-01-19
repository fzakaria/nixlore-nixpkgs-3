From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hoogle-local-wrapper should quote the command argument
Date: Mon, 19 Jan 2015 13:23:38 +0000
Message-ID: <5852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5852
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hoogle "[a] -> a"`

used to fail ("unknown flag: ->"), while

`hoogle "[a]->a"`

succeeded.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5852
base-commit: e5703d21a7a2d034ff701dec07e8c5f96f5aeb3d
