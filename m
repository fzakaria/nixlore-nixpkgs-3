From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve handling of rubbish in ghcWithPackages
Date: Wed, 13 Dec 2017 10:29:31 +0000
Message-ID: <30304.c351350016@nixpkgs.nixlore.dev>
In-Reply-To: <30304@nixpkgs.nixlore.dev>
References: <30304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30304#issuecomment-351350016
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filtering non-Haskell packages is a bit too agressive, one might have developer tools installed around.

I suggest we assert on non-derivations to catch errors like this.
