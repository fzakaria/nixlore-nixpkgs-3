From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Tue, 01 Apr 2014 10:45:06 +0000
Message-ID: <1840.c39192029@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39192029
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started http://hydra.cryp.to/jobset/nixpkgs/vcunat-stdenv. If everything goes well, http://hydra.cryp.to/build/46453 will give us a GHC binary for i686. In the past, Rob worked around the GHC build issues on hydra.nixos.org by importing the appropriate closure from my nix store.
