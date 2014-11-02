From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken mono applications
Date: Sun, 02 Nov 2014 16:15:45 +0000
Message-ID: <4782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4782
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can’t manage to build neither `fspot` nor `monodoc` (and hence `monodevelop` that depends on `monodoc`). Am I doing something wrong or are these packages broken?

I don’t know how to fix the derivations. They don’t have any maintainer. The packaged version of monodevelop is _very_ outdated (~2005).

Suggestion: remove these three derivations from nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4782
