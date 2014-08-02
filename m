From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot from USB fails on MacBook5,1
Date: Sat, 02 Aug 2014 09:53:29 +0000
Message-ID: <3431.c50958922@nixpkgs.nixlore.dev>
In-Reply-To: <3431@nixpkgs.nixlore.dev>
References: <3431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3431#issuecomment-50958922
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, here is nixos-livecd.conf:

```
title NixOS LiveCD
linux /boot/bzImage
initrd /boot/initrd
options init=/nix/store/4mh5dwj4k4dvgddsw5smdqaq1r14728i-nixos-14.04.291.a4ac76b/init root=LABEL=NIXOS_14.04 loglevel=4
```
