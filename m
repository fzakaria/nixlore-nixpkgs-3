From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.03 minimal fails fresh install (systemd-boot-builder)
Date: Tue, 29 May 2018 14:35:53 +0000
Message-ID: <38477.c392799815@nixpkgs.nixlore.dev>
In-Reply-To: <38477@nixpkgs.nixlore.dev>
References: <38477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38477#issuecomment-392799815
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This appear to be broken again. It did work for some time, but install media made from today (and a few days back) fail in the same way as in the top post.~~

Edit: Ignore me. We did something silly with efibootmgr to wipe EFI entries during install, which weirdly enough triggers exactly this error.
