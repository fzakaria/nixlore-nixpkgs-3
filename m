From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 26 Jan 2017 13:26:02 +0000
Message-ID: <22014.c275387472@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-275387472
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My entire override can be found [here](https://gist.github.com/FPtje/7b2eaf3afafebcdf34a02aecda54cb1e). There's `I2C` stuff, which might be useful for tinkering. The `INET`, `IP[6]_...`, `NETFILTER_`, `NF_` stuff is for the firewall (and for our VPN). 

Many things (like the PPP stuff) are probably not needed. The default Raspbian stuff can be found [here](https://github.com/raspberrypi/linux), scattered in Kconfig files.
