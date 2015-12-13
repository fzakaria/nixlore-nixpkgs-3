From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make fail2ban work again
Date: Sun, 13 Dec 2015 21:54:25 +0000
Message-ID: <11683.c164301532@nixpkgs.nixlore.dev>
In-Reply-To: <11683@nixpkgs.nixlore.dev>
References: <11683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11683#issuecomment-164301532
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste Thanks for the tip. I tried chroot building just then but couldn't get it to work. As a workaround I have removed `libsystemd-dev` from the debian system which I am building from. My other problem was that the travis build uses `cc` but my own builds use `gcc`.

@FRidh I have implemented your suggestions, thanks.
