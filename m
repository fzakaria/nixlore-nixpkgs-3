From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mailman: postorius & hyperkitty support
Date: Wed, 11 Sep 2019 07:55:33 +0000
Message-ID: <67951.c530266862@nixpkgs.nixlore.dev>
In-Reply-To: <67951@nixpkgs.nixlore.dev>
References: <67951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67951#issuecomment-530266862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, then it needs to become a proper package. Modules go in
site-packages and toPythonModule needs to be used  so it identifies as a
Python module.

On Wed, Sep 11, 2019, 09:49 Peter Simons <notifications@github.com> wrote:

> It is not a Python module that is usable otherwise.
>
> Users of Nixpkgs can use that module to set up the Mailman Web UI outside
> of NixOS.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/67951?email_source=notifications&email_token=AAQHZ36ZKP23RCSGFUDDJITQJCPIJA5CNFSM4IS6AZT2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD6NTFTI#issuecomment-530264781>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3YSXVF3GO44N2U3ZJ3QJCPIJANCNFSM4IS6AZTQ>
> .
>
