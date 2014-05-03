From: "ShadowCreator" <ShadowCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide ghcHEAD which is actually closer to HEAD
Date: Sat, 03 May 2014 05:18:24 +0000
Message-ID: <2428.c42096764@nixpkgs.nixlore.dev>
In-Reply-To: <2428@nixpkgs.nixlore.dev>
References: <2428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2428#issuecomment-42096764
X-GitHub-Login: ShadowCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you thought about using overrideDerivation and pointing src to a local copy of the GHC code? This means if you want a bleeding edge version you can just point it to a local clone of the repository. 

[The manual has an example of this using emacs.](http://releases.nixos.org/nixos/unstable/nixos-14.10pre42941.76b05b1/manual/#sec-customising-packages)
