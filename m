From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide official NixOS docker image to bootstrap install from other distributions
Date: Wed, 21 Mar 2018 04:18:40 +0000
Message-ID: <37485.c374830480@nixpkgs.nixlore.dev>
In-Reply-To: <37485@nixpkgs.nixlore.dev>
References: <37485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37485#issuecomment-374830480
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen those tools before, but I would prefer "simple to understand/audit" (but more manual) over "one click install" (but a magic black box), especially as they are unofficial projects.

(Also, my use case is a little different as I'd like to bootstrap a second install, not take over the original distribution.)

In the meantime, I'm working on a Dockerfile to build an image that will contain the closure of `nixos-install`. But I think it would be easier to build this from NixOS itself.
