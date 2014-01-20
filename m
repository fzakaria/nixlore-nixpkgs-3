From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add hoodle (pen notetaking program written in haskell) to nixpkgs
Date: Mon, 20 Jan 2014 14:48:55 +0000
Message-ID: <1558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1558
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made  a nix-expression of hoodle: pen notetaking program which is written in haskell.
The home page of hoodle is http://ianwookim.org/hoodle
It depends on several component libraries such as coroutine-object, hoodle-types, xournal-types, xournal-parser, hoodle-builder, hoodle-parser, hoodle-render and hoodle-core. I added all the necessary dependencies.  Current version is 0.2.2.1.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1558
base-commit: 88904928729ea72e879a5dddfbdddfdb0e61f729
