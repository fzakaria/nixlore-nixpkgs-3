From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce4 logout not working
Date: Sun, 22 May 2016 09:49:39 +0000
Message-ID: <15474.c220823576@nixpkgs.nixlore.dev>
In-Reply-To: <15474@nixpkgs.nixlore.dev>
References: <15474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15474#issuecomment-220823576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no, it _still_ works on the machine where it worked before. I can only reproduce it on another one which I mostly use just as a build slave. Hang during saving the session is also a point where these two machines differ; however, unchecking the "save session" option during logout doesn't help.

It's a bit strange, as the machines now use the same nixpkgs version, almost identical `configuration.nix` and similar dotfiles (hardware differs significantly).
