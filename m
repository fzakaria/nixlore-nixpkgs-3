From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Mon, 27 Jul 2020 11:38:28 +0000
Message-ID: <87400.c664345263@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-664345263
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it not possible to put it in the RPATH of emacs?

No, `binutils` & friends are still called.
