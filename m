From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Thu, 13 Dec 2018 19:02:07 +0000
Message-ID: <43836.c447082035@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-447082035
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could comment the example taffybar.hs as soon as I decipher what each expression means. `ewmh` in xmonad.hs.example was by far the most surprising thing.

The best thing to do is just to add an entry to the (soon to be created) FAQ.

> What do you mean by “logger information”? It gave me dock icons! XD
Oh that comment is outdated. I think the code changed but maybe the comment didn't.

EWMH allows taffybar to learn things about the state of the window manager.
