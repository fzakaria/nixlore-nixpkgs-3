From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mathematica: fix library paths
Date: Mon, 17 Jul 2017 03:55:27 +0000
Message-ID: <27440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27440
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR may fix https://github.com/NixOS/nixpkgs/issues/27401.

I applied this patch to my local nix expression of Mathematica 11.1.1 Japanese version and the problem has been solved. As I have only this version, I am not sure about whether this patch can fix the problem in the other versions. Sorry.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27440
base-commit: 27e503f00cf39755dcc1f59e592e727c5c9f3b71
