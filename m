From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add erlang modules
Date: Sat, 12 Dec 2015 14:54:23 +0000
Message-ID: <11651.c164159600@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651#issuecomment-164159600
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the Erlang packages have a `meta` attribute, i.e. there's no homepage URL, no short description, and -- most importantly -- no `meta.platforms`. I've inherited that latter attribute from Erlang in 7fb8050e402f699e068842c65697f08669e54669 to make these packages compile on Hydra: http://hydra.cryp.to/jobset/nixpkgs/erlang-updates.
