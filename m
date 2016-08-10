From: "tftio" <tftio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Parameterize postgres over user/group
Date: Wed, 10 Aug 2016 18:34:25 +0000
Message-ID: <17643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17643
X-GitHub-Login: tftio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like to run postgres as my interactive user, so add the ability to
specify a user/group pair in the cfg. Defaults to existing
postgres:postgres pair.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17643
base-commit: 26d25774fae5b60c0c5ddbf37bae163c9569e4ff
