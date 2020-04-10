From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Fri, 10 Apr 2020 07:45:26 +0000
Message-ID: <56446.c611921389@nixpkgs.nixlore.dev>
In-Reply-To: <56446@nixpkgs.nixlore.dev>
References: <56446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56446#issuecomment-611921389
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> creating completions for everything in Python takes a significant amount of time which I did not want to burden every new package installation with.

I didn't think of that, you are right: a single derivation would have to be rebuilt every time and it's definitely worse.

> If others find as well that the noise when initially building a system is too high to tolerate it could be worth the UI complexity of adding a toggle.

Probably not, as I said it's not a big deal.

Thank you for replying and sorry for the trouble.
