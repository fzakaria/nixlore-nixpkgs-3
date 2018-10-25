From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Increase Virtualbox disk image size"
Date: Thu, 25 Oct 2018 13:41:35 +0000
Message-ID: <48151.c433055555@nixpkgs.nixlore.dev>
In-Reply-To: <48151@nixpkgs.nixlore.dev>
References: <48151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48151#issuecomment-433055555
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would like it too...
It's highly possible the Hydra failure was just a transient error, but at the time the revert was the right thing to do in order to unbreak things.
For the moment I haven't come around to try and build locally like it was suggested in #46649 ...

I think we should maybe start with a VHD/VDI disk image that could easily be resized by VirtualBox, rather than a fixed-size raw image inside of a VMDK wrapper.
