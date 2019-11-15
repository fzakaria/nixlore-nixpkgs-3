From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 15 Nov 2019 11:28:33 +0000
Message-ID: <63720.c554324944@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-554324944
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: How do I add commands to run after image creation?

maybe you you could create a nixos sd-image based on the existing one [1] which enables openssh service by default... (assuming you plug the pi to some passwordless network, ethernet or something for it to be useful ;)

[1] https://nixos.wiki/wiki/NixOS_on_ARM#Build_your_own_image
