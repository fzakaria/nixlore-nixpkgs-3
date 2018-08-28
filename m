From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 07:56:45 +0000
Message-ID: <44937.c416487586@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416487586
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree on the bootstrap tools.

What if we give up on changing coreutils, and instead we add a
"coreutils-with-openssl" for use in NixOS? NixOS have that instead of the
plain coreutils.

On Tue, Aug 28, 2018 at 12:49:46AM -0700, Vladimír Čunát wrote:
> BTW, I believe we don't need to immediately propagate this change to the currently used bootstrap tools.  (Though we should make sure they still build and test OK, and the Hydra job checks that.)
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416485526

-- 
(Escriu-me xifrat si saps PGP / Write ciphered if you know PGP)
PGP key 7CBD1DA5 - https://emailselfdefense.fsf.org/
