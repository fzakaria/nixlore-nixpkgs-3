From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] elm-format: symlink latest version to `bin/elm-format`
Date: Mon, 17 Apr 2017 16:25:37 +0000
Message-ID: <24971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24971
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it stands, the package installs `bin/elm-format-0.18`, `0.17`, and `0.16`.  But I noticed that [elm-vim expects a binary that's just called `elm-format`](https://github.com/ElmCast/elm-vim/blob/b47d013d1fdfecc9e19df8034439b8e379813696/autoload/elm.vim#L42-L45), and that [all of elm-format's install instructions](https://github.com/avh4/elm-format#installation-) give you a single binary just called `elm-format`.

This seemed to be the simplest change to match community expectations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24971
base-commit: 15d60bcb53adf5c490fcb73e8d84093ab2d51ffd
