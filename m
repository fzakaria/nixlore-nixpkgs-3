From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] meson: enable auto_features by default
Date: Wed, 19 Jun 2019 01:26:07 +0000
Message-ID: <63493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disabled them by default when they were introduced in

https://github.com/NixOS/nixpkgs/pull/42994

but enabling them probably makes more sense:

https://github.com/NixOS/nixpkgs/pull/54398
https://github.com/NixOS/nixpkgs/pull/63491

We will probably need to adjust dependencies like in https://github.com/NixOS/nixpkgs/pull/63491 all over the place.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63493
base-commit: 85483ca76a045b309e514935c142fe97644fdf51
