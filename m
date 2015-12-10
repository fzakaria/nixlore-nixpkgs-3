From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: add service
Date: Thu, 10 Dec 2015 00:59:02 +0000
Message-ID: <11565.c163452875@nixpkgs.nixlore.dev>
In-Reply-To: <11565@nixpkgs.nixlore.dev>
References: <11565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11565#issuecomment-163452875
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look, Gentoo doesn't seem to be creating a special user[1](https://gitweb.gentoo.org/repo/gentoo.git/tree/app-emulation/rkt/rkt-0.8.0.ebuild) for it and imports the unit files from the project. It looks like the upstream repo also uses socket activation and has another rkt-gc service[2](https://github.com/coreos/rkt/tree/master/dist/init/systemd)
