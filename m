From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow crashes on GPU
Date: Wed, 20 Nov 2019 19:58:20 +0000
Message-ID: <67257.c556317707@nixpkgs.nixlore.dev>
In-Reply-To: <67257@nixpkgs.nixlore.dev>
References: <67257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-556317707
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should likely close this. I believe it has been fixed.

On Wed, Nov 20, 2019, 12:35 coreyoconnor <notifications@github.com> wrote:

> With nixos-unstable I am able to use GPUs (nvidia) with tensorflowWithCuda
> .
>
> I do use a customized build of tensorflowWithCuda and jupyter service but
> I don't think those should matter. Copied here in case:
>
>    -
>    https://github.com/coreyoconnor/nix_configs/blob/master/nixpkgs-config/overlays/tensorderp.nix#L19
>    -
>    https://github.com/coreyoconnor/nix_configs/blob/master/tensorderp.nix
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/67257?email_source=notifications&email_token=AADWWN5L6VNS54CWUPFTW6DQUVYMVA5CNFSM4IOVNR5KYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEETCUFA#issuecomment-556149268>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWWN7IJ22MTF2MITE3EBLQUVYMVANCNFSM4IOVNR5A>
> .
>
