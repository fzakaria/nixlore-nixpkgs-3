From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpc-coveralls: jailbreak for GHC 8.6
Date: Tue, 08 Jan 2019 05:37:26 +0000
Message-ID: <53627.c452181584@nixpkgs.nixlore.dev>
In-Reply-To: <53627@nixpkgs.nixlore.dev>
References: <53627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53627#issuecomment-452181584
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, hpc-coveralls has one revdep: scotty. scotty only wants hpc-coveralls if you set a build flag.
