From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: This software may cause boot or other problems in the future. Please ask its authors not to store data in the boot track
Date: Tue, 07 Aug 2018 10:21:03 +0000
Message-ID: <44587.c411009236@nixpkgs.nixlore.dev>
In-Reply-To: <44587@nixpkgs.nixlore.dev>
References: <44587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44587#issuecomment-411009236
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://askubuntu.com/questions/195390/grub-gives-messages-about-the-boot-sector-being-used-by-other-software-what-sho

It's a problem with neither. In fact, grub is so helpful that it doesn't overwrite that data. The "solution" you might be looking for is to wipe those sectors. That will remove the warning (and the data).
