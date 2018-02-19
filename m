From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Mon, 19 Feb 2018 15:45:35 +0000
Message-ID: <19629.c366730650@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-366730650
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on master, seems it is still failing
```
localectl                                                                                                                                                ~/gpgme
   System Locale: LANG=fr_FR.UTF-8
       VC Keymap: fr
      X11 Layout: us,fr
       X11 Model: pc104
     X11 Options: eurosign:e

teto@jedha> localectl list-keymaps                                                                                                                                       
Failed to read list of keymaps: No such file or directory
[1] teto@jedha> localectl list-locales                                                                                                                                  
teto@jedha> localectl list-x11-keymap-models                                                                                                                             
Failed to open keyboard mapping list. No such file or directory
```
