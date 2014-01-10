From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: Convert relative submodule URLS to absolute URLS
Date: Fri, 10 Jan 2014 05:14:41 +0000
Message-ID: <1482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1482
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch-git does not convert relative submodule urls into absolute
urls based on the parent's origin. This patch adds support for
repositories which are using the relative url syntax.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1482
base-commit: 153b4ccf7148aaaa3761f546d43743775ea143ca
