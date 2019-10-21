From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: do not use cudatoolkit at all on darwin
Date: Mon, 21 Oct 2019 12:02:53 +0000
Message-ID: <71454.c544482863@nixpkgs.nixlore.dev>
In-Reply-To: <71454@nixpkgs.nixlore.dev>
References: <71454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71454#issuecomment-544482863
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they all should be inputs from nixpkgs. I'll work on that.

On Mon, Oct 21, 2019, 7:59 AM Renaud <notifications@github.com> wrote:

> Couldn't you use opencl-clhpp, clblas and from nixpkgs as build inputs ?
> And clfft too now. :)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/71454?email_source=notifications&email_token=AEOIX273URSNAUUH6RUGILLQPWKS3A5CNFSM4JCVDOGKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEB2CDXY#issuecomment-544481759>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AEOIX2YA7BXTAAVGYW4ENIDQPWKS3ANCNFSM4JCVDOGA>
> .
>
