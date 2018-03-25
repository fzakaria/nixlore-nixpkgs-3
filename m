From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome2.zenity: Add docbook_xml_dtd_412 to prevent build failure
Date: Sun, 25 Mar 2018 17:09:21 +0000
Message-ID: <37005.c375986363@nixpkgs.nixlore.dev>
In-Reply-To: <37005@nixpkgs.nixlore.dev>
References: <37005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37005#issuecomment-375986363
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of several packages I've had to do the same transform to.  All
appear to be attempting to download the stylesheet over the network. Which,
on my CI, is mostly blocked. ( That does cause, on purpose, the CI to
rebuild most from scratch. )

Could this be impacted by sandboxing? I'm not convinced that given hydra
succeeded there is not an issue.

On Sun, Mar 25, 2018, 05:10 Michael Raskin <notifications@github.com> wrote:

> Hm a Hydra build has recently succeeded…
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/37005#issuecomment-375965667>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AACGDWV3B3q-KR3tkrpQbg2Xo-CNAtbCks5th4lJgaJpZM4Sq-Uo>
> .
>
