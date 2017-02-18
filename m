From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Sat, 18 Feb 2017 15:28:14 +0000
Message-ID: <22388.c280852445@nixpkgs.nixlore.dev>
In-Reply-To: <22388@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#issuecomment-280852445
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point taken; the code itself is correct, the interaction of automatic translation to networkd options left out the deprecated options.
If the deprecated options are not used, it works in any case, as well as when networkd is not used.

I’m not sure how to pass the merged options through to the networkd implementation.
