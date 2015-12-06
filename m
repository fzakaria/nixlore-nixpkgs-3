From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim-addon-local-vimrc does not source anything
Date: Sun, 06 Dec 2015 13:49:42 +0000
Message-ID: <11502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11502
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does get instaled; vim autocompletes it's commands, but even when manually calling `:SourceLocalVimrc` it doesn't echo back my test-echo.
When I `:source /path/to/my/.vimrc` it does echo back.

It looks like no one is using it, or at least [no one on github](https://github.com/search?q=vim-addon-local-vimrc+language%3ANix&ref=searchresults&type=Code&utf8=%E2%9C%93).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11502
