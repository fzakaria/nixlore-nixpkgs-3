From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmplayer: update to 0.11.3d
Date: Mon, 24 Jun 2013 14:12:10 +0000
Message-ID: <669.c19909120@nixpkgs.nixlore.dev>
In-Reply-To: <669@nixpkgs.nixlore.dev>
References: <669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/669#issuecomment-19909120
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs kdelibs and gtk? Unusual combination.

Does it need mplayer on PATH? If yes, then it would be better to wrap it in.
