From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: 4.8.1 -> 4.8.2; apply XSAs
Date: Sun, 29 Oct 2017 09:51:44 +0000
Message-ID: <30896.c340249763@nixpkgs.nixlore.dev>
In-Reply-To: <30896@nixpkgs.nixlore.dev>
References: <30896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30896#issuecomment-340249763
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah let’s apply them. we do or will run qemu on arm. Thanks for taking a
look!
On Sun, Oct 29, 2017 at 10:48 michalpalka <notifications@github.com> wrote:

> Thanks a lot @NeQuissimus <https://github.com/nequissimus> 👍
>
> Some comments:
>
>    - We might not need XSA-233, because we are using oxenstored
>    - Similarly, XSA-235 and XSA-245 seem to only affect ARM
>
> It's probably a good idea to apply them anyway. What would you say
> @grahamc <https://github.com/grahamc>?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/30896#issuecomment-340249538>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrIhDUZcR2HWpNZKtcsV6KHgeIPsrks5sxEn0gaJpZM4QJ9aH>
> .
>
