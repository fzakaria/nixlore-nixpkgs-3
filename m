From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't use KDE cursor
Date: Wed, 10 May 2017 13:13:40 +0000
Message-ID: <25444.c300477690@nixpkgs.nixlore.dev>
In-Reply-To: <25444@nixpkgs.nixlore.dev>
References: <25444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25444#issuecomment-300477690
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, Breeze and Oxygen cursors are SVG; some applications cannot handle SVG cursors. It is also possible that Steam hardcodes XDG search paths, so it find user-installed themes but not system-installed themes.

CC: @jagajaga
