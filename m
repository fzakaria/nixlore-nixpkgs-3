From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Mon, 02 Jul 2018 19:52:35 +0000
Message-ID: <42677.c401914851@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#issuecomment-401914851
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also occurred to me that we could expose `services.xserver.displayManager.session.script` as an option. This would allow people with niche setups to override the default script. Currently `services.xserver.displayManager.sessionCommands` only appends to the default script.
