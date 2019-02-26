From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/fish: generate autocompletions from man pages"
Date: Tue, 26 Feb 2019 23:07:44 +0000
Message-ID: <56439.c467652679@nixpkgs.nixlore.dev>
In-Reply-To: <56439@nixpkgs.nixlore.dev>
References: <56439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56439#issuecomment-467652679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> feel free to revert if you don't want to wait for the fix

Since a lot of people will run into this I guess reverting makes total sense in order not to make them angry with their beloved OS.
I'm kind of shocked this has not been discovered before. If only a handful of people had tested your PR it surely would have.

> I feel like the quick workaround of adding `checkCollisionContents = false` probably isn't the right thing to do?

I haven't looked at the code so I'm not even sure why you're considering it only a workaround.
