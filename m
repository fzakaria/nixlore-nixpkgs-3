From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Fri, 14 Feb 2014 19:04:36 +0000
Message-ID: <1718.c35113971@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-35113971
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric Well look at that, it builds successfully on unstable. Cool.

I'm interested to know why the package on 13.10 is broken. I'm not an expert on Nix, but shouldn't purity + CI testing ensure that the kind of error that I experienced doesn't occur? What was the difference between the build on my machine and that on the CI server?
