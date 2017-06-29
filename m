From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Simplify dependency code
Date: Thu, 29 Jun 2017 04:33:12 +0000
Message-ID: <26948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26948
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a bit simpler now, but more importantly it scales better when I double the number of sorts of dependencies as part of my cross compilation work in https://github.com/NixOS/nixpkgs/pull/26805

###### Things done

No hashes of default CI'd builds should be changed. [Those hooks that are now appended to `nativeBuildInputs` are not added by default.]

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26948
base-commit: c4430ba2489bae21a3502e7fc859199fafbe0d36
