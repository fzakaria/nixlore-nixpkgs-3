From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package upgrades: Request link to changelog in commit message?
Date: Sat, 17 Nov 2018 16:43:13 +0000
Message-ID: <50483.c439630262@nixpkgs.nixlore.dev>
In-Reply-To: <50483@nixpkgs.nixlore.dev>
References: <50483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50483#issuecomment-439630262
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog I think structured `meta` entries are not supported?

Amending commits is not a straightforward approach, as the person to review would often be a person without access to updater bot branches.

I would say that direct link to changelog vs indirect link to a page that usually has the changelog might be a useful distinction for expectation management. Or maybe not.
