From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDE - systemsettings fails to show "Workspace theme" due to missing QTQuickControls dependency
Date: Thu, 28 Jul 2016 01:57:02 +0000
Message-ID: <17235.c235777004@nixpkgs.nixlore.dev>
In-Reply-To: <17235@nixpkgs.nixlore.dev>
References: <17235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17235#issuecomment-235777004
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, here are my various versions normally requested for nixpkgs issues. I'm on the current latest nixos-unstable channel.
```
$ nixos-version
16.09pre87431.3badad8 (Flounder)

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre87431.3badad8"

$ nix-env --version
nix-env (Nix) 1.11.2
```
