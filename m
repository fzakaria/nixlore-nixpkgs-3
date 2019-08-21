From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Wed, 21 Aug 2019 05:13:51 +0000
Message-ID: <66762.c523299134@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-523299134
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it may be useful to have, and it could possibly used as a buildtime
dependency, however, I am not in favor of using this anywhere in Nixpkgs as
runtime dependency, because typical users will have an interpreter for
other reasons anyway.

On Wed, Aug 21, 2019, 00:36 Florian Klink <notifications@github.com> wrote:

> So we do agree exposing the arguments in a composable way as in that PR is
> something useful to have in nixpkgs?
>
> In that case, any feedback to the code itself?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/66762?email_source=notifications&email_token=AAQHZ326HC7T4YJLNNGLJ33QFRWYHA5CNFSM4IMPZFI2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD4X3WIA#issuecomment-523221792>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAQHZ34TM5BA537V6PDERWLQFRWYHANCNFSM4IMPZFIQ>
> .
>
