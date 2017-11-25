From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: issues with darwin frameworks
Date: Sat, 25 Nov 2017 03:46:09 +0000
Message-ID: <24237.c346916607@nixpkgs.nixlore.dev>
In-Reply-To: <24237@nixpkgs.nixlore.dev>
References: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237#issuecomment-346916607
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems that `darwin.cf-private` _should_ do what we need here, but either the `shellHook` isn't being run for some reason, or something else is stomping on `$NIX_LDFAGS`.
