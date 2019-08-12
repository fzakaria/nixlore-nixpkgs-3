From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl overrides are discarded when pulled in via fetchpatch, but overrideAttrs are not
Date: Mon, 12 Aug 2019 01:38:55 +0000
Message-ID: <66499.c520279847@nixpkgs.nixlore.dev>
In-Reply-To: <66499@nixpkgs.nixlore.dev>
References: <66499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66499#issuecomment-520279847
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil said:

> Try changing nixpkgs `fetchurl = import ../build-support/fetchurl` to `fetchurl = callPackage ...

Indeed `callPackage` seems to make it work.

me:

> Should that be changed this way?

@Infinisil siad:

> Yeah I'd say so
> Seeing the eval stats for that will be interesting
