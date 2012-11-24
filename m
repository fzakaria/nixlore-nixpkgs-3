From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Sat, 24 Nov 2012 16:58:17 +0000
Message-ID: <185.c10679587@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10679587
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rok Garbas notifications@github.com writes:

> +1 ... how do you actually tell when hydra is done building this?

There is no grey number anymore like now.

We have 548 failing packages and should check whether these are also
broken in master or whether the python changes caused it.

I rebased my personal branch ontop of the python branch, have a couple
of packages that would be built, i.e. hydra failed to build them and am
now looking into these.

To use the python channel:
% sudo -H nix-channel --list 
python http://hydra.nixos.org/jobset/nixpkgs/python-rework/channel/latest
nixos http://nixos.org/releases/nixos/channels/nixos-unstable

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
