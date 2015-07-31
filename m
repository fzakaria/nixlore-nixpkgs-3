From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts.fonts requires a reboot
Date: Fri, 31 Jul 2015 14:37:01 +0000
Message-ID: <9027.c126710381@nixpkgs.nixlore.dev>
In-Reply-To: <9027@nixpkgs.nixlore.dev>
References: <9027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9027#issuecomment-126710381
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xserver is not restarted by default under changes, and I think this is right

what is wrong, is that nothing is echo-ed into console when some user actions are required after `nixos-rebuild`. There are "preactions", like "download this file yourself because it is non-free", but no "postactions"

though these are thoughts only on "An xserver restart might be enough" part, not on bug itself
