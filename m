From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vim-plugins: init vimpreviewpandoc with python plugins and bugfixes
Date: Mon, 29 Feb 2016 17:43:16 +0000
Message-ID: <13575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13575
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package python dependencies
- [x] package vimplugin and dependencies
- [x] vimpreviewpandoc needs neovim compatibility
- [x] htmltreediff needs python3 compatibility https://github.com/christian-oudard/htmltreediff/issues/4  (unless we can declare it python2 only somehow?)

Fixes issue #12931

cc @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13575
base-commit: 25d18f400f400d6739b116814a792871af79b14c
