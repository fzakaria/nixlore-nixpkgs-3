From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Sun, 14 Apr 2019 15:11:55 +0000
Message-ID: <59091.c482995757@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-482995757
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, will keep investigating when I have the time in the next few weeks.
Thanks for the help so far!

On Sun, Apr 7, 2019, 19:08 Dmitry Kalinkin <notifications@github.com> wrote:

> We don't hardcode any latex path in our anki derivation, so you shouldn't
> need to do anything to it. But the texlive that Anki picks up from the
> PATH environment variable must be operational.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-480650690>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACiZGmz_Moak0rGXKAEMckrVZA-qZJrPks5vepZ1gaJpZM4cgiaj>
> .
>
