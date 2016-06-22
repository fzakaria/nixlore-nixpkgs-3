From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make default config an argument default instead of using null check
Date: Wed, 22 Jun 2016 08:37:22 +0000
Message-ID: <16416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16416
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks cleaner to me, but subtly changes semantics in that passing in `config = null;` doesn't trigger defaults but rather (usually) errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16416
base-commit: 977e0c659972e76bc876c9d42c4788befd759d26
