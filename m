From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Mon, 02 Jul 2018 19:59:57 +0000
Message-ID: <42677.c401916606@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#issuecomment-401916606
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Apologies, I am not familiar with "manual" Xorg setups (I use KDE plasma). From looking at the xsession script, it seems like these env vars could be set in `~/.xprofile` if we move the sourcing of `~/.xprofile` to the beginning.
