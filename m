From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mention Bot
Date: Sun, 13 Nov 2016 03:59:25 +0000
Message-ID: <20375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20375
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In #20373 (and previous Atom PRs, I assume), the Mention Bot has been tagging `jhasse` (intentionally not pinging GH handle directly) despite him being on the blacklist.

@domenkozar has reported this upstream in facebook/mention-bot#178

I played with my own instance of Mention Bot for a bit and don't seem to run into the issue described there.
I am wondering if it has to do with the load on https://mention-bot.herokuapp.com

Setting up our own "NixOS Butler" is trivial and free. The only thing we would need it to change are the webhooks.

Of course, this is rather low priority but I can understand it being annoying to `jhasse` if he does not want to be pinged every time I update Atom.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20375
