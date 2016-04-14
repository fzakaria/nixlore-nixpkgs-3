From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mongodb: fix broken pcre dep
Date: Thu, 14 Apr 2016 20:47:01 +0000
Message-ID: <14703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14703
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pcre dep was updated in default.nix but not here. Maybe this variant was missed in a merge because it's a recent addition.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14703
base-commit: 358900674b9ecf85ef4add5fa36aa0eb94f76c36
