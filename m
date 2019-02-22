From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Fri, 22 Feb 2019 07:26:14 +0000
Message-ID: <56135.c466300737@nixpkgs.nixlore.dev>
In-Reply-To: <56135@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#issuecomment-466300737
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I corrected all the things you noticed (thanks for the thorough review btw!), but noticed that imageio has an incompatibility with Python 2.7 anymore, see https://github.com/imageio/imageio/issues/436 - so we'll have to wait for a word from the author.
The world would be so much simpler without Python 2 support. :/
