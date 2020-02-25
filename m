From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Tue, 25 Feb 2020 13:51:05 +0000
Message-ID: <75160.c590876553@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-590876553
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the issue that `awesome` wm displays only garbage even though my bitmap font of choice has `.otb` files. Could this be related to the thing you describe here, @rnhmjoj :

> I meant the issue that Pango still loads the wrong fonts if both type 1 and open type are present.

If yes, what is a workaround/fix for that? Breaking all old bitmap fonts is _bad_, breaking new ones though such a thing is __worse__.
