From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Fix ManageDocks bug
Date: Sun, 19 Feb 2017 15:41:51 +0000
Message-ID: <22380.c280927100@nixpkgs.nixlore.dev>
In-Reply-To: <22380@nixpkgs.nixlore.dev>
References: <22380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22380#issuecomment-280927100
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad. I forgot to add our patch to the upstream `xmonad` distribution. It's working now, though not in 16.09. Maybe we should backport this new version of `xmonad` `xmonad-contrib` (and presumably, `xmonad-extras`) to 16.09?  The only Haskell dependency that I had to update was `X11`.
