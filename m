From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/artwork
Date: Fri, 24 Oct 2014 11:18:47 +0000
Message-ID: <2214.c60374336@nixpkgs.nixlore.dev>
In-Reply-To: <2214@nixpkgs.nixlore.dev>
References: <2214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2214#issuecomment-60374336
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 

Yes, that's true but not what i meant. Currently we ship a 640x480 splashimage with NixOS. On my screen that image is scaled up to 1920x1080 which change the aspect ratio .

This is actually not a big problem for splash images that have gradients and text. But the hydra logo has a uniform ascpect ratio. If you create a 4:3 image and Grub scales it to 16:9 the logo will be stretched horizontally.
