From: "othercriteria" <othercriteria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: init at 0.4.14
Date: Wed, 07 Mar 2018 18:18:27 +0000
Message-ID: <35609.c371232733@nixpkgs.nixlore.dev>
In-Reply-To: <35609@nixpkgs.nixlore.dev>
References: <35609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35609#issuecomment-371232733
X-GitHub-Login: othercriteria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Looking into that now.

On Wed, Mar 7, 2018 at 7:46 AM, Yegor Timoshenko <notifications@github.com>
wrote:

> *@yegortimoshenko* requested changes on this pull request.
>
> That doesn't take care of Lutris components installable via the interface
> (IIRC that includes Wine, various emulators). The proper solution is
> buildFHSUserEnv.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/35609#pullrequestreview-101979746>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAluzSqN_cjjmcQ2h5L_tn-iopFiWetks5tcADMgaJpZM4SSo8k>
> .
>
