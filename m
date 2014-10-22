From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv: support force-creating all directories and symlinking only files
Date: Wed, 22 Oct 2014 20:05:20 +0000
Message-ID: <4621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4621
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would simplify, for example, https://github.com/NixOS/nixpkgs/pull/4577 expression (or maybe there is just another, better way?). Another (more grained) approach would be to add a list argument which specifies directories that should be created and not symlinked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4621
