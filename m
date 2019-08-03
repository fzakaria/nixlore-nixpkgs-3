From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden_rs 1.9.1: build failure
Date: Sat, 03 Aug 2019 13:55:21 +0000
Message-ID: <65839.c517926450@nixpkgs.nixlore.dev>
In-Reply-To: <65839@nixpkgs.nixlore.dev>
References: <65839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65839#issuecomment-517926450
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your quick response and work on this package.

I'll use your solution in the interim before unstable is unstuck.

Guess this report can be closed.

Thanks again, have a good weekend.

Le sam. 3 août 2019 à 15:31, arcnmx <notifications@github.com> a écrit :

> /build/bitwarden_rs-1.9.0-vendor
>
> The unstable channel has been stuck this past week, you'll need to use
> unstable-small or overrides or something to get 1.9.1 and the patch
> <https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/bitwarden_rs/cargo-lock-lettre.patch>
> I included with the 1.9.1 update (I doubt it will apply cleanly to 1.9.0
> but it could be backported/recreated easily enough).
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/65839?email_source=notifications&email_token=AADF7AQEPKQQ2FGHMY5BD4DQCWCBXA5CNFSM4IJC2MP2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD3POQMI#issuecomment-517924913>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADF7AS2WX3TY3YNLZZ4BNTQCWCBXANCNFSM4IJC2MPQ>
> .
>
