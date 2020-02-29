From: "mmequignon" <mmequignon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: next-browser : UI is blank
Date: Sat, 29 Feb 2020 15:35:01 +0000
Message-ID: <81367.c592957311@nixpkgs.nixlore.dev>
In-Reply-To: <81367@nixpkgs.nixlore.dev>
References: <81367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81367#issuecomment-592957311
X-GitHub-Login: mmequignon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the config file :
```lisp
; $HOME/.config/next/init.lisp
(in-package :next)
(add-to-default-list 'vi-normal-mode 'buffer 'default-modes)
```
