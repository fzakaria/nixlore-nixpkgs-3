From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: VMWare Workstation
Date: Sat, 11 Dec 2021 19:55:54 +0000
Message-ID: <56814.c991765959@nixpkgs.nixlore.dev>
In-Reply-To: <56814@nixpkgs.nixlore.dev>
References: <56814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56814#issuecomment-991765959
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only attempt I'm aware of at this was by me! (I'm the guy who was linked to in the Discourse link above.)

I've just posted an update on that page but I'm afraid it still doesn't work. I've packaged up the latest installer, it does install and you can run "vmware-workstation" to start it BUT it just complains about missing kernel headers because I'm not currently building and installing the kernel modules.

I'm 99.99% certain once I do add the code to build and install the kernel modules it will then fail on the same thing it did before - lacking sudo access. I'll give it a shot as time permits though.

If anyone else wants to jump in though and help me with this - I would REALLY appreciate the help! I know porting proprietary apps isn't the most popular thing and I know VirtualBox is already ported to NixOS so it's not urgent but it would be nice to have the option and once it's in nixpkgs - it should be very easy to keep up-to-date.
