From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: change python version detection
Date: Mon, 01 Jun 2015 22:47:38 +0000
Message-ID: <8125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8125
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of explicitly stating "I want version 3" or "I want version 2"
you now simply specify what the `python` argument will be, and
vim_configurable will set up the flags for you. `config.vim.python` must
be set, still.

This is a complete rewrite of the PR I submitted in June 2015.

(Branch name is a bit of a misnomer, but that's the name of the package I use to test.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8125
base-commit: 4e50af7e63388440554797e6e029040df052cc47
