From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Sat, 04 Jun 2016 21:02:50 +0000
Message-ID: <14318.c223778165@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-223778165
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's related to the X11 layout?

``` sh
$ localectl status
   System Locale: LANG=en_US.UTF-8
       VC Keymap: dvp
      X11 Layout: n/a
```
