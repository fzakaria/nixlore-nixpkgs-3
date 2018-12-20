From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strongswan: doesn't build on master
Date: Thu, 20 Dec 2018 09:55:45 +0000
Message-ID: <52552.c448939572@nixpkgs.nixlore.dev>
In-Reply-To: <52552@nixpkgs.nixlore.dev>
References: <52552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52552#issuecomment-448939572
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also https://github.com/NixOS/nixpkgs/pull/51767 which turns on `pruneLibtoolFiles` by default, preventing these problems more generally (would also have to go through staging of course).

Hydra has almost nothing to do at the moment though https://hydra.nixos.org/queue-summary, so we should probably start up staging-next again.
