From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Thu, 19 Jan 2017 10:09:11 +0000
Message-ID: <21953.c273732363@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273732363
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suddenly I found a fix for this: run [Compton](https://wiki.archlinux.org/index.php/Compton) with `--backend=glx` flag (like, just run) and the tearing is fixed! Not sure how it works (I thought that WM must support GLX rendering by itself but it works happily alongside XMonad).
