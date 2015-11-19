From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically mention potential reviewers on pull-requests using mention-bot
Date: Thu, 19 Nov 2015 23:13:18 +0000
Message-ID: <11160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11160
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently there was some discussion (probably in a NixCon video) that we should have some way to mention people on pull requests which they may be interested in. [Facebook just released this bot](https://github.com/facebook/mention-bot) which uses `git blame` to guess who to mention, and it requires 0 effort on our part to integrate. Maybe we should try it?

Obviously it would be nice to have a bot which uses the maintainer information embedded in nixpkgs, but that would take time to code and doesn't seem likely to actually happen. On the other hand, `mention-bot` could be set up and running one minute from now, so I suggest we try it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11160
