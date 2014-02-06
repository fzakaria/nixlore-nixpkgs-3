From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: systemd user services
Date: Thu, 06 Feb 2014 14:01:13 +0000
Message-ID: <1689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1689
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So systemd supports user services, and some/most of nixos modules would not need a lot of changing to work in user environemnts(ex. changing the state dir). @zefhemel used supervisor for that(https://github.com/zefhemel/nix-docker), but that's not necessary and i would like to implement this, but first i would also like to get comments from others and especially @edolstra how to properly implement this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1689
