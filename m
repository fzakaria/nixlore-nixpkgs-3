From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/artwork
Date: Fri, 24 Oct 2014 10:21:53 +0000
Message-ID: <2214.c60369620@nixpkgs.nixlore.dev>
In-Reply-To: <2214@nixpkgs.nixlore.dev>
References: <2214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2214#issuecomment-60369620
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with grub splashimage is that grub use the highest display resolution available and scale the image up/down to this display resolution. A 640x480 (4:3) image with the hydra logo would just look terrific at 1920x1080 (16:9)
