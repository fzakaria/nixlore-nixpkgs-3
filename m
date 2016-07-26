From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Neverwinter Nights: add the game
Date: Tue, 26 Jul 2016 08:31:10 +0000
Message-ID: <10981.c235197383@nixpkgs.nixlore.dev>
In-Reply-To: <10981@nixpkgs.nixlore.dev>
References: <10981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10981#issuecomment-235197383
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we should not add more `requireFile`-based packages unless there is a really good reason. (E.g. OracleJDK, although I'd personally prefer to get rid of that one too.) This would be a candidate for the `nixpkgs-warez` repo if we ever create it.
