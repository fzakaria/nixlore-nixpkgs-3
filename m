From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] New Package: GNU Stow
Date: Thu, 05 Sep 2013 10:14:26 +0000
Message-ID: <915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/915
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled over a nice use of GNU Stow today[1](http://brandon.invergo.net/news/2012-05-26-using-gnu-stow-to-manage-your-dotfiles.html). The author stores his dotfiles in a separate directory and automatically links them in place with GNU Stow.
This pull request packages the latest release of stow.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/915
base-commit: 207aa56201758700dd8481bce9c84b332de9b55b
