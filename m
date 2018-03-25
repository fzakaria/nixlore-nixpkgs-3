From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Sun, 25 Mar 2018 18:31:11 +0000
Message-ID: <5829.c375992383@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-375992383
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to report that I've successfully installed NixOS on a Macbook Air (late 2011), which previously had the same issue. That wasn't easy: I booted an Ubuntu live cd, then followed @chris-martin 's excellent guide to install NixOS from there (https://gist.github.com/chris-martin/4ead9b0acbd2e3ce084576ee06961000).

My first attempt had the exact same result: I saw the system-boot menu, and then a blank screen.

Then I tried again, this time setting Grub2 as the boot loader (and disabling systemd-loader). It worked!

I suggest switching to Grub2 for the installation CD. Not sure how to do it though.
