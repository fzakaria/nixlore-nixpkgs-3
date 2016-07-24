From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 19:41:18 +0000
Message-ID: <17170.c234797614@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234797614
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am mostly out of ideas now :(. I suspect this is not due to the `dec-locator` and is only triggered due to the particular conditions. May be turn off the `sixel-graphics` along with the `dec-locator` and see if it helps.  I will monitor this bug to see if any one else faces a similar issue, so we have more info.
