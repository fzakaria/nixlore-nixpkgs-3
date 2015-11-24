From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose minimum required Nix version.
Date: Tue, 24 Nov 2015 19:16:49 +0000
Message-ID: <11250.c159377542@nixpkgs.nixlore.dev>
In-Reply-To: <11250@nixpkgs.nixlore.dev>
References: <11250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11250#issuecomment-159377542
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what's the motivation? I mean, if the minimum version is not met, you can't even import Nixpkgs...

Also, what is the `all-packages.nix` argument for? Overloading a function to make it return something completely different seems ugly.
