From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pivy: fix build
Date: Tue, 10 Sep 2019 17:33:48 +0000
Message-ID: <68433.c530042282@nixpkgs.nixlore.dev>
In-Reply-To: <68433@nixpkgs.nixlore.dev>
References: <68433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68433#issuecomment-530042282
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because of the new setup hooks based buildPythonPackage. It no longer
sets configure, build and install phases.

On Tue, Sep 10, 2019, 18:41 Gabriel Ebner <notifications@github.com> wrote:

> Backported as 31c5751
> <https://github.com/NixOS/nixpkgs/commit/31c575190c0ebf91c6963f1be5af19f163e9d90a>
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/68433?email_source=notifications&email_token=AAQHZ36R6S2LQNRFZ7MCQV3QI7EZ5A5CNFSM4IVKA4SKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD6LXX4Y#issuecomment-530021363>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3433XTGCYKJH67MQCDQI7EZ5ANCNFSM4IVKA4SA>
> .
>
