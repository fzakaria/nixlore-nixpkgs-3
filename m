From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-app: init at git 2015/08/16
Date: Sun, 16 Aug 2015 11:03:40 +0000
Message-ID: <9277.c131524951@nixpkgs.nixlore.dev>
In-Reply-To: <9277@nixpkgs.nixlore.dev>
References: <9277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9277#issuecomment-131524951
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp How would you design such a mechanism for nixos? For now I'm mainly interested into xdg-app-helper, which seems to be the part that does all the namespacing magic and which works without all the ostree overhead. I'm thinking of using it for the local nixup environment (nixup shell) and for having wine applications that can be installed into the nix store.
