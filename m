From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroku: 5.6.32 -> 7.16.0
Date: Mon, 17 Sep 2018 21:40:27 +0000
Message-ID: <46804.c422181114@nixpkgs.nixlore.dev>
In-Reply-To: <46804@nixpkgs.nixlore.dev>
References: <46804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46804#issuecomment-422181114
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport:

[detached HEAD 1934cbb6a61] heroku: 5.6.32 -> 7.16.0
 Author: Bob van der Linden <bobvanderlinden@gmail.com>
 Date: Mon Sep 17 22:23:44 2018 +0200
 2 files changed, 32 insertions(+), 71 deletions(-)
 rewrite pkgs/development/tools/heroku/default.nix (86%)
[detached HEAD c922f7b92a6] heroku: skip build phase
 Author: Bob van der Linden <bobvanderlinden@gmail.com>
 Date: Mon Sep 17 22:33:52 2018 +0200
 1 file changed, 2 insertions(+)
[detached HEAD 4ba68be6d50] heroku: set HEROKU_DISABLE_AUTOUPDATE=1
 Author: Bob van der Linden <bobvanderlinden@gmail.com>
 Date: Mon Sep 17 22:34:45 2018 +0200
 1 file changed, 2 insertions(+), 1 deletion(-)
[detached HEAD 0ad7d4feb7f] heroku: fix homepage
 Date: Mon Sep 17 22:38:22 2018 +0100
 1 file changed, 1 insertion(+), 1 deletion(-)
