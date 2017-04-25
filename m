From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X server not listening even with xserver.enableTCP
Date: Tue, 25 Apr 2017 18:29:41 +0000
Message-ID: <25125.c297123223@nixpkgs.nixlore.dev>
In-Reply-To: <25125@nixpkgs.nixlore.dev>
References: <25125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25125#issuecomment-297123223
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would perhaps make sense to make lightdm module set those automatically if `services.xserver.enableTCP` is set to true. Not sure how that's handled in other display managers. Any thoughts on this?
