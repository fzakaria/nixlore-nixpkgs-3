From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: How long is "one line"?
Date: Thu, 16 Nov 2017 04:02:15 +0000
Message-ID: <31728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31728
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for opening up an annoying bikeshed issue here, but I hope this will be a quick question: What do we consider the ideal maximum line length to be for Nix code in this repo? I ask because there are a couple places in the manual that seem to imply that somebody has a line length in mind:

1. The doc for the `description` field to `mkDerivation`:

   > A short (one-line) description of the package.

2. There's a place in the style guide that says:

   > if they don't fit on one line

As a contributor, I don't care what it is, I just want to make people happy, so can we write that number down somewhere? I'll be glad to PR the docs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31728
