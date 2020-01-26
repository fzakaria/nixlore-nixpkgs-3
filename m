From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sun, 26 Jan 2020 11:18:33 +0000
Message-ID: <76420.c578492137@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-578492137
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I did, but the error still persist. I don't what is
actually happening. But I'll try to figure it out.

On Sun, Jan 26, 2020, 4:42 PM Bastien Rivière <notifications@github.com>
wrote:

> @Rizary <https://github.com/Rizary> you fix this issue by adding in
> ~/.config/nixpkgs/config.nix:
>
> {
>   android_sdk.accept_license = true;
> }
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/76420?email_source=notifications&email_token=ABXDECFT2IVSLEVHE2B2WG3Q7VLH3A5CNFSM4J67XXWKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEJ5P4QA#issuecomment-578485824>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABXDECB7BI3HIAPT2MVVMGDQ7VLH3ANCNFSM4J67XXWA>
> .
>
