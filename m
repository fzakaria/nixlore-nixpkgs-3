From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Mon, 25 Sep 2017 00:01:53 +0000
Message-ID: <29290.c331749155@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331749155
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lightdm got my hopes up because it didn't freeze like GDM and SLiM, but still didn't launch Gnome or XMonad. I was also able to use ctrl-alt-1, surely able to just being able to use the keyboard/touchpad in general, although it just gave me a black screen with no TTY prompt.

XMonad doesn't open a terminal or do anything by default, you have to use keybindings to open a terminal, but I'm assuming you knew that? (Just making sure you know that xmonad is indeed not being launched.) Not sure about what happens when using xmonad with gnome though.

Anyway so this *might* mean that a plain X session is not the problem, and the problem might be to do with either xmonad or gnome (if it isn't the lack of the .Xauthority file).
