From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.13.3 -> 1.13.4
Date: Tue, 05 Nov 2019 19:14:11 +0000
Message-ID: <72516.c549975250@nixpkgs.nixlore.dev>
In-Reply-To: <72516@nixpkgs.nixlore.dev>
References: <72516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72516#issuecomment-549975250
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Since most Go applications compile quickly using much less resources than other compilers, I don't believe you gain much by merging to staging. I've been merging Go upgrades directly to master. What do you think?
