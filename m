From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Fri, 15 Nov 2019 22:00:17 +0000
Message-ID: <72480.c554545523@nixpkgs.nixlore.dev>
In-Reply-To: <72480@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#issuecomment-554545523
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I intentionally left some things out because they caused errors in CI.
I recommend we attack this problem in 2 steps. This PR goes in first (since
it has already been reviewed and approved) and then the second PR (where
you'll put in the improvements) can be much smaller and easier to review.
Does that sound reasonable?

On Fri, 15 Nov 2019, 21:02 Ben Wolsieffer, <notifications@github.com> wrote:

> I submitted it: #73472 <https://github.com/NixOS/nixpkgs/pull/73472>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/72480?email_source=notifications&email_token=AAF4I6M7MPJGWTOT42NIWDTQT4E43A5CNFSM4JH7VYFKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEEGWRTI#issuecomment-554526925>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAF4I6JFWUSG2VWH5XHSSQDQT4E43ANCNFSM4JH7VYFA>
> .
>
