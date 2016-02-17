From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS: keyboard not working after boot
Date: Wed, 17 Feb 2016 10:09:34 +0000
Message-ID: <6132.c185133268@nixpkgs.nixlore.dev>
In-Reply-To: <6132@nixpkgs.nixlore.dev>
References: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-185133268
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's possible to detect the sony laptop in nixos-generate-config to load the right module. It would be helpful to get the `lsusb -vvvv` (install the usbutils package) and `lspci -vvvv` outputs so we can add the detection.
