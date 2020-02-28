From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadence doesn't see jack
Date: Fri, 28 Feb 2020 15:55:10 +0000
Message-ID: <55574.c592575217@nixpkgs.nixlore.dev>
In-Reply-To: <55574@nixpkgs.nixlore.dev>
References: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574#issuecomment-592575217
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.

I've had no trouble with zynaddsubfx. That's one that's worked for me.

How would the gcc version come into play here?

On Fri, Feb 28, 2020 at 4:39 AM Bignaux Ronan <notifications@github.com>
wrote:

> I'd problem with zynaddsubfx, rebuild it fix the mess.
>
> before :
>
> Cannot read socket fd = 3 err = No such file or directory
> CheckRes error
> Could not read result type = 22
> Client name = temp-client conflits with another running client
> Cannot connect to the server
>
>
> after :
>
>
> Starting Audio: JACK
> Jack buffer resized
> Audio Started
>
> So i you use package compiled with same gcc version, it would work, old
> are break. I donno what to do now , i imagine mass rebuild for new release
> would fix that all ?
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/55574?email_source=notifications&email_token=AABUYZ4D5TRMH3TEZWZMBHDRFDLV7A5CNFSM4GWTIPQKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOENH4YXY#issuecomment-592432223>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABUYZ4OONP77JGFWJJTLT3RFDLV7ANCNFSM4GWTIPQA>
> .
>

--
"I have delusions of grandeur. I believe myself to be Steve Jones"
