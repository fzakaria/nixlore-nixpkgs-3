From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Tue, 13 Oct 2020 16:47:36 +0000
Message-ID: <79877.c707872863@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-707872863
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So let’s get rid of the generic levenshtein function in this PR and only
add the specialized version for now, it seems like this was the only
objection left.

On Sat, Oct 10, 2020 at 12:17 AM Silvan Mosberger <notifications@github.com>
wrote:

> I wouldn't mind this being merged, though I might continue my attempt at
> implementing this in Nix directly soon, which then would make this PR
> redundant.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-706420403>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZQVTCVKXVDZALGQGILSJ6DV5ANCNFSM4KTNQRHQ>
> .
>
