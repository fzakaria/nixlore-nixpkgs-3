From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 08:52:48 +0000
Message-ID: <35557.c372947202@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-372947202
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing the Pypi Version for 2.13.0 now for a few days and it seems to work fine. What I tested was only RSS feeds and the downloading of .torrent files that match my criteria. The previous crashes with the Pypi seems to have been because of my long list of series entries (over 600) and the var limitations of sqlite.
