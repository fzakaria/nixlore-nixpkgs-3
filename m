From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iwd: 0.22 -> 1.0
Date: Thu, 28 Nov 2019 14:45:21 +0000
Message-ID: <72321.c559520216@nixpkgs.nixlore.dev>
In-Reply-To: <72321@nixpkgs.nixlore.dev>
References: <72321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72321#issuecomment-559520216
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you downgrade ell too with IWD and you can get back up and running.
That's what I did.

On Thu, Nov 28, 2019, 05:21 zimbatm <notifications@github.com> wrote:

> Correct.
> I tried reverting the IWD upgrade. This doesn't work, there were some
> build failures, I don't remember the details. Presumably some other
> packages are now depending on the latest IWD.
> I tried cherry-picking the NetworkManager upgrade. Now I get this new
> error instead:
>
> Nov 27 15:00:05 no1 NetworkManager[1026]: <warn>  [1574863205.7424] device (wlp5s0): No agents were available for this request.
> Nov 27 15:00:05 no1 NetworkManager[1026]: <error> [1574863205.7425] device (wlp5s0): Activation: (wifi) Network.Connect failed: GDBus.Error:net.connman.iwd.Aborted: Operation aborted
> Nov 27 15:00:05 no1 NetworkManager[1026]: <warn>  [1574863205.7433] device (wlp5s0): Activation: failed for connection 'Leazero'
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/72321?email_source=notifications&email_token=AACP25EHKL56DFQ6LDTCM73QV6SUVA5CNFSM4JG7OIE2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEFMJRYI#issuecomment-559454433>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACP25AQ5HJ7WFVS2MAETPTQV6SUVANCNFSM4JG7OIEQ>
> .
>
