From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-logind problem?
Date: Tue, 21 Apr 2015 10:26:29 +0000
Message-ID: <4923.c94737642@nixpkgs.nixlore.dev>
In-Reply-To: <4923@nixpkgs.nixlore.dev>
References: <4923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4923#issuecomment-94737642
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I'm still getting this error message in my logs. When starting up my laptop, if I try to log in right after the `kdm` login prompt appears, the login fails. Everytime I have to try twice. I always log in successfully on the second try. However if I wait a bit (say a minute or two) before trying to login, I can do so on first attempt. I'm using `kdm` as my display manager and `i3` as my window manager on `nixos-unstable (15.05pre60707.4e51a46)`.

My guess is some systemd services are not starting up in the correct order. I haven't tried digging into this though, so I could be wrong.
