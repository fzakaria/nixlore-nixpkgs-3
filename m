From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Wed, 01 Jun 2016 22:21:42 +0000
Message-ID: <15174.c223142736@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-223142736
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed my problem -- I should have chosen not `xfce + xmonad` but `xfce` session to have XMonad started by `xfce4-session` (I usually do that but I forgot now). Otherwise all applications that are started via xmonad do not inherit Xfce's GTK theme.
