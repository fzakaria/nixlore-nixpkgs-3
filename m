From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vte: ensure bash vte snippet appears first
Date: Fri, 23 Aug 2019 14:48:48 +0000
Message-ID: <67351.c524344169@nixpkgs.nixlore.dev>
In-Reply-To: <67351@nixpkgs.nixlore.dev>
References: <67351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67351#issuecomment-524344169
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the initial post, it was proposed without much explanation why it is better #40878 (comment)

Right, think it's because it's "global" but these very options operate on files in `/etc`

> Won’t we need the same for zsh?

I'd check, but it looks like that module orders things differently.
