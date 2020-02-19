From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Wed, 19 Feb 2020 06:14:20 +0000
Message-ID: <80379.c588054326@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-588054326
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it fails in the checkPhase we could export PYTHONPATH as NIX_PYTHONPATH.

On Tue, 18 Feb 2020, 22:08 Jon, <notifications@github.com> wrote:

> the quick option wont work, if someone has protobuf and google_api_core
> in their environment, they will only be able to pick up one of those files,
> but not both. This is instance that the unit tests demonstrate the package
> is in a defunct state. For ZHF, I would just disable.
>
> —
> You are receiving this because you are on a team that was mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/80379?email_source=notifications&email_token=AAQHZ32DHHUT4CZDCEO55D3RDRE6JA5CNFSM4KWZNMRKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEME6HAY#issuecomment-587850627>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ36KGL6LEE45US2NG23RDRE6JANCNFSM4KWZNMRA>
> .
>
