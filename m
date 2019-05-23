From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Thu, 23 May 2019 16:52:46 +0000
Message-ID: <61851.c495299011@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-495299011
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, it seems difficult to do this on a MacBook [1]. Next time my system freezes, I'll try to attach an external keyboard.

[1] https://superuser.com/questions/652385/how-do-i-use-magic-sysreq-keys-on-a-mac

-------- Original Message --------
On May 22, 2019, 13:08, Michael Weiss wrote:

>> My mouse won't use and the shortcuts to switch out of x11 don't work.
>
> In case it helps (this saved me a couple of times): If it's only X11 you should be able to switch to another virtual console after leaving the RAW mode: https://en.wikipedia.org/wiki/Magic_SysRq_key#Commands ("Switch the keyboard from raw mode, used by programs such as X11 and SVGALib, to XLATE mode").
>
> If that works you might be able to obtain more debug information / logs (these issues are unfortunately difficult to track down...).
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/issues/61851?email_source=notifications&email_token=AEAMYRXIZZ334OATRYNN553PWWR4DA5CNFSM4HOQGVZKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODWAFZFI#issuecomment-494951573), or [mute the thread](https://github.com/notifications/unsubscribe-auth/AEAMYRSTG62TJIXRD3D57NLPWWR4DANCNFSM4HOQGVZA).
