From: "amscto" <amscto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Wed, 30 Dec 2020 18:40:46 +0000
Message-ID: <51258.c752719510@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-752719510
X-GitHub-Login: amscto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For my part I will test the use of networking.wg-quick.interfaces instead of networking.wireguard.interfaces for configuring my client and report back if that worksforme.

networking.wg-quick.interfaces worksforme (without setting DNS).  I get DNS via my original non wireguarded IP connection.  A separate topic for me is to understand the best way of handling DNS in a wireguarded environment.
