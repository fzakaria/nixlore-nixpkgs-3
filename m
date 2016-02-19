From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Simplify fetchurl assertion logic.
Date: Fri, 19 Feb 2016 04:43:14 +0000
Message-ID: <13111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13111
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two lines I removed technically assert the exact same thing, since `!a -> b`
is equivalent to `a || b`. So, I replaced the two lines with the more symmetric
form to make it clearer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13111
base-commit: cc58339345399d6831fb2e44801e5aca33e4323a
