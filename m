From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost156: remove separate lib directory
Date: Thu, 30 Oct 2014 23:38:23 +0000
Message-ID: <4739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4739
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a question than a PR -- why do we have separate -lib output for Boost 1.56? I was stuck for some time wondering where had /lib disappeared. It also is not included into LIBRARY_PATH, so my package for which I've tried to use it failed to link. (with this patch it works) Also -- how can I access this separate -lib output from another package?

CC @peti @wkennington (maintainers) Thanks for the answers!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4739
base-commit: 5b2b008ea9d3c42d40524bc16e44f82e9cb9bb6c
