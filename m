From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ddclient: Make it work.
Date: Mon, 26 Dec 2016 20:17:21 +0000
Message-ID: <21417.c269239237@nixpkgs.nixlore.dev>
In-Reply-To: <21417@nixpkgs.nixlore.dev>
References: <21417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269239237
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm with tomberek here. Unless it is a highly exceptional case not to use dyndns.com it should not be default. So far, I don't know anyone using it (I certainly don't) but I open to any evidence. In general I doubt that the majority of dynamic DNS user use an oracle-owned pay-only service.

Also I'm not convinced by the broken config file. If you don't set the other parameters such as domain or user it doesn't work either. 

Why is the path quoted? It's a simple value (https://nixos.org/nix/manual/#idm140737318208368).
