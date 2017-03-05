From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (this time with docs)
Date: Sun, 05 Mar 2017 17:54:43 +0000
Message-ID: <23130.c284247037@nixpkgs.nixlore.dev>
In-Reply-To: <23130@nixpkgs.nixlore.dev>
References: <23130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23130#issuecomment-284247037
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> e: did the user use `pkgs.foobar`? `mypkgs.foobar`?

I see. But it should be ok to reference the derivation name and tell the user in a general way I think. Package names are inherently not very nice to have as references because it corrupts the idea of the  *input hash* as authority of version, instead of the arbitrary package name.
