From: "GallagherCommaJack" <GallagherCommaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver/awesome buggy video output when changing resolution of screen
Date: Wed, 28 Feb 2018 08:51:02 +0000
Message-ID: <30502.c369164067@nixpkgs.nixlore.dev>
In-Reply-To: <30502@nixpkgs.nixlore.dev>
References: <30502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30502#issuecomment-369164067
X-GitHub-Login: GallagherCommaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fixed enough to support my normal workflow, but not actually 100% fixed for me.
`arandr` still doesn't do the right thing if I try to use both my laptop and desktop monitors side by side instead of mirrored.
The screen on the right will invariably be locked to whatever the main display area was showing at the time of the I set the layout using `arandr`.
Script can be found [here](https://pastebin.com/QRRiJqke).
Scrot of what happens when I run that script ![here](https://user-images.githubusercontent.com/5674469/36778366-60b33ac6-1c21-11e8-918e-e813763b3cad.png)
