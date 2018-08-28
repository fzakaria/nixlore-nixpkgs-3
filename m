From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 07:20:34 +0000
Message-ID: <44937.c416477871@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416477871
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah you mean the rebuilds.

Right, an openssl-for-coreutils would do.

The speed increase in the hash programs is worth it, I think.

On Tue, Aug 28, 2018 at 12:02:12AM -0700, Vladimír Čunát wrote:
> Change in linking doesn't prevent rebuilds &ndash; it would work if we split away `openssl-for-coreutils` and didn't update that version too often.
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416473608

-- 
(Escriu-me xifrat si saps PGP / Write ciphered if you know PGP)
PGP key 7CBD1DA5 - https://emailselfdefense.fsf.org/
