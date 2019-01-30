From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails with error: Nix daemon out of memory
Date: Wed, 30 Jan 2019 20:47:40 +0000
Message-ID: <36799.c459102718@nixpkgs.nixlore.dev>
In-Reply-To: <36799@nixpkgs.nixlore.dev>
References: <36799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36799#issuecomment-459102718
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also running into this issue on an 8GB machine (w/o swap).

As a workaround, I am `nixos-rebuild build`ing a smaller version of my actual target configuration from which I am going to try to either build the full version (with an up-to-date `nix-daemon`) or revert.
