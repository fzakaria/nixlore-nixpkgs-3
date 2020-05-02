From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrade to NixOS 20.03, desktop session "none+xmonad" does not reset root window
Date: Sat, 02 May 2020 17:11:13 +0000
Message-ID: <86338.c622985191@nixpkgs.nixlore.dev>
In-Reply-To: <86338@nixpkgs.nixlore.dev>
References: <86338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86338#issuecomment-622985191
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have realised that XMonad/X11 is working, it just appears to have hung because the login screen stays up instead of being replaced by the default black background. I have updated the issue report to reflect this.
