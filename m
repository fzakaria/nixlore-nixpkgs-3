From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ppl: 1.0 -> 1.1, and fix build (add patch to fix ptrdiff_t errors)
Date: Tue, 21 Jul 2015 22:03:58 +0000
Message-ID: <8933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8933
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm updating to 1.1 because that's the version that the patch (from
Fedora) applies to. According to patch author, the patch comes from
upstream ppl git repo, but unfortunately it's not included in the latest
release :(

Removing old patch that doesn't apply anymore.

WARNING: Only build tested ppl itself, no other dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8933
base-commit: 2a3a761639f8e5a0c393e8c2cb093ae89de76659
