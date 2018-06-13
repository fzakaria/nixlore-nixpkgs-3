From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Wed, 13 Jun 2018 20:00:41 +0000
Message-ID: <40186.c397066558@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-397066558
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I believe that you should be able to fully compile taffybar-2.1.2 with this pull request because I have removed all hsc files. The gcc call with too many arguments was occuring in this call, (cabal actually seems to properly handle deduplicating these flags AFAICT).

Can you verify?
