From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networking: do not copy /etc/rpc on non-glibc systems
Date: Mon, 29 Oct 2018 21:31:58 +0000
Message-ID: <49311.c434088319@nixpkgs.nixlore.dev>
In-Reply-To: <49311@nixpkgs.nixlore.dev>
References: <49311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49311#issuecomment-434088319
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I'll take a look at the branch. I'm using nixos as a base off of which to build an embedded ARM-based home server appliance, and I've mostly got everything I want working (although it seems like NFS may be out of the question). Now, I'm contributing back the patches I think would make sense in mainline nixpkgs (should I work off your branch instead?). I've had to make substantial changes to nixpkgs, but I now have a musl-based ARM board that boots and gives me a getty. I've switched out systemd with runit to make it work of course, because systemd does not support musl, and I'm not going to fight that battle :)
