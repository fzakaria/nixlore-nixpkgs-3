From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Sat, 12 May 2018 16:07:31 +0000
Message-ID: <40388.c388565183@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-388565183
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcrben "Fresh configuration" just means the default configuration which is created by `nixos-generate-config --root /mnt` (i.e. the same config a new user would have). Which means the problem has nothing to do with my old configuration.

[Here is a simple configuration which reproduces the problem for me.](https://gist.github.com/Pauan/d89ba184c017db846b7cf8fdb4e2a68b)

[Here is the exact laptop that I am using.](http://www.eluktronics.com/N857HK1-5P2H32R-RTS)

@teto Maybe, but my problem happens 100% of the time, and it has nothing to do with the lid moving (I keep my lid closed and I use an external monitor).
