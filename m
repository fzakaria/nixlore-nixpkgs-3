From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Sat, 24 Feb 2018 15:32:42 +0000
Message-ID: <35355.c368236278@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-368236278
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking https://github.com/NixOS/nixpkgs/commit/e349ccc77febd45abbd14be14f7de123ec4a4da2#commitcomment-27757112 here as I'm fairly concerned about making this change unconditionally -- it would break every NixOS desktop's user sound after an update, which IMO is not justified by a small closure size benefit in default server setups.
