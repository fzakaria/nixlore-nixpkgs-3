From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi fails to scan with ES-60W
Date: Mon, 02 Nov 2020 11:36:47 +0000
Message-ID: <71070.c720418489@nixpkgs.nixlore.dev>
In-Reply-To: <71070@nixpkgs.nixlore.dev>
References: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070#issuecomment-720418489
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mwilsoncoding 
+ [AFAIK there is no need to add the driver to udev manually](https://github.com/NixOS/nixpkgs/blob/1dc37370c489b610f8b91d7fdd40633163ffbafd/nixos/modules/services/hardware/sane.nix#L125)
+ Can you reproduce the same behavior when running the GUI, `utsushi`?
+ I think there was a build flag or something to enable verbose output. However, I forgot which one. If you find out, just give add that flag to your package via override and give it a spin, maybe the debug output includes some insightful information?
+ Oh, and if this really is a bug in utsushi, try reporting it back to epson itself
