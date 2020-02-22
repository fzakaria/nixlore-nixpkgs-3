From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium not working with xmonad?
Date: Sat, 22 Feb 2020 02:37:12 +0000
Message-ID: <80749.c589908807@nixpkgs.nixlore.dev>
In-Reply-To: <80749@nixpkgs.nixlore.dev>
References: <80749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80749#issuecomment-589908807
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to reproduce on any of the channels you are on, did `vscodium` work before if you used it? Have you tried rebuilding it `nix-build "<nixpkgs>" -A vscodium --check` and seeing if the outputs match or building from another channel?

Here's a command to build from master for example `nix-build -I nixpkgs=https://api.github.com/repos/NixOS/nixpkgs/tarball/master "<nixpkgs>" -A vscodium`
