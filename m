From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 19:57:39 +0000
Message-ID: <43308.c405708144@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405708144
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo that shouldn't be part of our problem: hydron should expect users to import a lot of files in one swoop and handle (if it has that) gelboorus rate limits, or implement rate limiting itself. E.g. nix-index handles this by limiting the number of active requests to be always <100.
