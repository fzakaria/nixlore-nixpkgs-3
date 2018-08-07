From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Tue, 07 Aug 2018 19:07:30 +0000
Message-ID: <43836.c411167782@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-411167782
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley gnome-settings-daemon can provide certain meta data that is needed to get information.

What I DEFINITELY know works is:

https://github.com/IvanMalison/dotfiles/blob/0123b6a5d15e9fc4984cb2089faeb6a21e463856/nixos/configuration.nix#L231

But I'm not exactly sure why that is.
