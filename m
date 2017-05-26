From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE ignores choice of XMonad window manager on first attempt
Date: Fri, 26 May 2017 15:13:02 +0000
Message-ID: <18238.c304308924@nixpkgs.nixlore.dev>
In-Reply-To: <18238@nixpkgs.nixlore.dev>
References: <18238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18238#issuecomment-304308924
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laMudri does it work by now or do you still have Problems? I did a quick test after backporting these commits and according to pgrep `xmonad` was running and I didn't notice any significant differences after logging out and back in again (but I cant really verify this because I don't know what to expect).
