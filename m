From: "moesasji" <moesasji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-session: fix lock screen not working with light-locker
Date: Mon, 07 Aug 2017 20:03:05 +0000
Message-ID: <28004.c320765437@nixpkgs.nixlore.dev>
In-Reply-To: <28004@nixpkgs.nixlore.dev>
References: <28004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28004#issuecomment-320765437
X-GitHub-Login: moesasji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit Upstream has fixed this in a slightly different/better way by exposing an option that can be used by xfconf-query, see https://github.com/Distrotech/xfce4-session/blob/master/scripts/xflock4

Here I went for the quick and dirty fix as I don't see how to use xfconf-query from configuration.nix (yet).
