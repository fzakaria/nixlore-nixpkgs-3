From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI Boot Option fails to start after fresh 19.03 install
Date: Mon, 07 Oct 2019 17:01:04 +0000
Message-ID: <70518.c539108646@nixpkgs.nixlore.dev>
In-Reply-To: <70518@nixpkgs.nixlore.dev>
References: <70518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70518#issuecomment-539108646
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies, I was up quite late battling with it and wanted to make sure
my issue was recorded.

It turns out in my BIOS I had set a default within the 'boot from' hard
disk option even though per efibootmgr Linux was first.

I successfully booted with grub though, so I can't yet say sysytemd-boot
works for me.

As soon as possible Ill revert to the installer default, ensure that
'smart' override atop efi boot order is set, and report back.

Probably good to add to FAQ of manual in case others waste 5 hours with
this same silly 'smart' BIOS issue.

On Sun, Oct 6, 2019, 16:16 Dmitry Kalinkin <notifications@github.com> wrote:

> @codygman <https://github.com/codygman> You never explain how things go
> wrong for you. Is there an error message that you see? At what point?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/70518?email_source=notifications&email_token=AABXEN3OYNR2SFKPAVI2URDQNJIS7A5CNFSM4I53NCO2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEAOUIOQ#issuecomment-538788922>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AABXEN5XODOPOTJJDQLLBDDQNJIS7ANCNFSM4I53NCOQ>
> .
>
