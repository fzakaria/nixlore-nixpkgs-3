From: "sol" <sol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Tue, 17 Jul 2018 14:58:15 +0000
Message-ID: <43498.c405612910@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405612910
X-GitHub-Login: sol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit you mention has "temporary" in the name commercialhaskell/stack#4132 (comment). For the record, I agree a deprecation cycle would have been prudent, as I argued in haskell/cabal#5412. But if they called the feature "temporary", I'd say that's a pretty clear indication they don't intend it as a first class solution and reserve the right to remove it.

@Ericson2314 as I mentioned [elsewhere](https://github.com/haskell/cabal/issues/5105#issuecomment-364362356):

One more thing, the discussion on this feature and a code comment use the term *temporarily*. I want to point out that temporarily in this context means "temporarily, while the action passed to `withSandboxBinDirOnSearchPath` is running" and **not**  temporarily as in "temporary workaround".
