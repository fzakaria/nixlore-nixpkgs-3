From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grantpt failed: Operation not permitted
Date: Tue, 26 Jul 2016 20:48:11 +0000
Message-ID: <17284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17284
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the most recent nixos-unstable `16.09pre87431.3badad8`, when I tried to run `xfce4-terminal`, it would fail with the error `grantpt failed: Operation not permitted`.

After a little bit of search I found this:
http://lists.science.uu.nl/pipermail/nix-dev/2010-January/003752.html

And resolved the issue by adding my user to the `tty` group.

I would just like to people having the same issue to avoid having to search elsewhere than Github, so this issue is just a way for people to find this solution easily.

Best.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17284
