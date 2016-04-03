From: "blakesweeney" <blakesweeney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install chicken scheme on darwin
Date: Sun, 03 Apr 2016 22:34:42 +0000
Message-ID: <12686.c205068499@nixpkgs.nixlore.dev>
In-Reply-To: <12686@nixpkgs.nixlore.dev>
References: <12686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12686#issuecomment-205068499
X-GitHub-Login: blakesweeney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into other similar issues where something is broken due to a broken dependency (qutebrowser for example). Brokenness should probably propagate to packages that use a broken package. Either way I'm fine with closing this until a fix is available.
