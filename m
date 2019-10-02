From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: waterfox-bin: init at 56.0.1
Date: Wed, 02 Oct 2019 00:56:33 +0000
Message-ID: <33184.c537290465@nixpkgs.nixlore.dev>
In-Reply-To: <33184@nixpkgs.nixlore.dev>
References: <33184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33184#issuecomment-537290465
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some expressions for building both waterfox 56 and the 68 alpha from source [here](https://github.com/Shados/nixos-config/blob/26fc0c0ef588f6746d13a94b83bddcdf8910fe4a/bespoke/pkgs/default.nix#L208-L418). They could be cleaner, especially if firefox-common were exposed in `pkgs` in nixpkgs, but they work. I'm not interested in upstreaming them into nixpkgs personally, as I have doubts on whether waterfox has any real future. As things stand, I don't know of any usably modern browsers that I like, orz.
