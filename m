From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 14 Jan 2018 19:59:42 +0000
Message-ID: <33057.c357537712@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-357537712
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm inclined to merge as it is, perhaps after agreeing on the `addPassthru` nitpick.  I'd leave `checkMetaRecursively` as it is for now; (maybe with a note that) we can improve its precision later.
> `addPassthru`: OK, let me add a warning for now and remove just before 18.03 branch-off.

OK. OK. LGTM.

Updated the branch. Feel free to merge as is, or do something different.
