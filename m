From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sun, 15 Jul 2018 02:34:40 +0000
Message-ID: <19231.c405063025@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-405063025
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If any xmonad users are experiencing these issues, know that compton is not mutually exclusive with xmonad, and that, at least in my case, adding services.compton.enable = true; to my configuration.nix completely solved this issue.

Weird. I'm running on xmonad, and have compton enabled, and I'm still getting screen tearing. Did you enable compton's vsync?
