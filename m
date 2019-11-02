From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 1.5.5 -> 1.7.2
Date: Sat, 02 Nov 2019 00:20:10 +0000
Message-ID: <72435.c548990640@nixpkgs.nixlore.dev>
In-Reply-To: <72435@nixpkgs.nixlore.dev>
References: <72435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72435#issuecomment-548990640
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea to upgrade as the current version is using
temporary packages in go.mod. Future builds would fail when those repos are
deleted

On Sat, Nov 2, 2019, 1:04 AM ofborg[bot] <notifications@github.com> wrote:

> @ofborg <https://github.com/ofborg>[bot] requested your review on: #72435
> <https://github.com/NixOS/nixpkgs/pull/72435> chezmoi: 1.5.5 -> 1.7.2.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/72435?email_source=notifications&email_token=AATDAUAKA3VTFGD63DLTD23QRRHPHA5CNFSM4JH4EPGKYY3PNVWWK3TUL52HS4DFWZEXG43VMVCXMZLOORHG65DJMZUWGYLUNFXW5KTDN5WW2ZLOORPWSZGOUS5GBOY#event-2763677883>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AATDAUEABEMIO7ASEEXRXLDQRRHPHANCNFSM4JH4EPGA>
> .
>
