From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: nodejs-5_x : no-xcode.patch fails
Date: Mon, 18 Jan 2016 22:16:46 +0000
Message-ID: <12305.c172668743@nixpkgs.nixlore.dev>
In-Reply-To: <12305@nixpkgs.nixlore.dev>
References: <12305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12305#issuecomment-172668743
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan Working on this. Hydra does not contain a successful build of node 5 on Darwin. Trying to find a working commit of it, but that can require stdenv rebuilds.
