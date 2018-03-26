From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Mon, 26 Mar 2018 15:35:02 +0000
Message-ID: <37861.r106956681@nixpkgs.nixlore.dev>
In-Reply-To: <37861@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#pullrequestreview-106956681
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

I was thinking of a more general solution where the plugins' `nix-support/setup-hook` would be loaded before starting terraform but that works as well. Plus I'm not sure that `setup-hook` is intended for that use-case.

Reviewed-by: zimbatm <zimbatm@users.noreply.github.com>
