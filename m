From: "eugenezastrogin" <eugenezastrogin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Wed, 17 Apr 2019 17:26:51 +0000
Message-ID: <7132.c484185685@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-484185685
X-GitHub-Login: eugenezastrogin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is followed immediately by kernel panic.

I have that same exact problem on Acer Swift 3 SF314-56-5403.
Followed the same steps, ended up with the kernel panic.
Unfortunately, legacy boot is not an option on my model, so I have to make it work somehow... :(

[Kernel panic message](https://imgur.com/a/i6tCXHw)

**UPDATE**: After battling with NixOS for 4 days, I ended up installing it via Ubuntu LiveCD using this [instruction.](https://gist.github.com/chris-martin/4ead9b0acbd2e3ce084576ee06961000)

BTW, there is a relevant issue [here](https://github.com/NixOS/nixpkgs/issues/5829) but no advice from there helped in my case.
