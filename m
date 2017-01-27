From: "goffrie" <goffrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Fri, 27 Jan 2017 15:44:32 +0000
Message-ID: <21148.c275696173@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275696173
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the command is `paxmark m $binary` to turn [edit: off] MPROTECT.

On Fri, Jan 27, 2017 at 10:42 AM, Thomas Tuegel <notifications@github.com>
wrote:

> Ah, now we are getting somewhere! It looks like a known issue that Dropbox
> does not work under PaX. We apparently need to set some flags
> <https://github.com/nning/linux-pax-flags/blob/master/simple.conf#L52>
> but I don't know how to do that. Maybe someone who knows more about PaX?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275695729>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABLtTukasHzQMcJcrOFXqNnqnKtBf9DOks5rWhCAgaJpZM4LNF6H>
> .
>

--
Segmentation fault
