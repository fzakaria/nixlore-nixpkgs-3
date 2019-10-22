From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-channel --update && nix-env -u` caused one package to be replaced with another identically named one
Date: Tue, 22 Oct 2019 17:41:31 +0000
Message-ID: <71682.c545074484@nixpkgs.nixlore.dev>
In-Reply-To: <71682@nixpkgs.nixlore.dev>
References: <71682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71682#issuecomment-545074484
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But given that nixpkgs.dex still resolves to the same thing, how did I end
up with the other one?

On Tue, Oct 22, 2019, 11:20 AM Tor Hedin Brønner <notifications@github.com>
wrote:

> nix-env --upgrade simply looks for packages with same name unfortunately.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/71682?email_source=notifications&email_token=AA4A7SDFOZP2NX7NCVA4BQ3QP4K27A5CNFSM4JDRCCM2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEB6EGQY#issuecomment-545014595>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA4A7SFJPH66KFU2S53FFB3QP4K27ANCNFSM4JDRCCMQ>
> .
>
