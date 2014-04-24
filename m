From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/artwork
Date: Thu, 24 Apr 2014 21:42:31 +0000
Message-ID: <2214.c41336251@nixpkgs.nixlore.dev>
In-Reply-To: <2214@nixpkgs.nixlore.dev>
References: <2214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2214#issuecomment-41336251
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just use fetchurl to get it from anywhere you want. But it shouldn't be in the Nixpkgs repo because we shouldn't have big binaries there.

We could create a nixos-art repo, but git really isn't ideal for that...
