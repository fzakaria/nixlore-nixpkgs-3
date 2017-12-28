From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Thu, 28 Dec 2017 10:06:11 +0000
Message-ID: <19926.c354263556@nixpkgs.nixlore.dev>
In-Reply-To: <19926@nixpkgs.nixlore.dev>
References: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926#issuecomment-354263556
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/33129 wires up boot packages in a way that each ghc now directly depends on a binary ghc for building.

@dhess if you can work on aarch64 from here on, that would be great. I've only tested linux.
