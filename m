From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Allow kpcli to work with xclip
Date: Tue, 09 Feb 2016 11:49:26 +0000
Message-ID: <12886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12886
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a kpcli user and rely on it to copy my passwords to the x clipboard. Adding a two perl packages to the wrapper, one of which I also needed to add to nixpkgs did the trick.

I did not include a dependency upon xclip itself since this would pull in the X libs and that is a bit heavy for my taste. I think the most practical path here is to just let the user install xclip if they wish to.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12886
base-commit: b5d9636c668e13a3e4d5d6f4591e43d3f4ebfe8c
