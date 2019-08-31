From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eduroam SSL incompatibilities
Date: Sat, 31 Aug 2019 01:05:36 +0000
Message-ID: <67540.c526787224@nixpkgs.nixlore.dev>
In-Reply-To: <67540@nixpkgs.nixlore.dev>
References: <67540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67540#issuecomment-526787224
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of normal HTTPS requests, everything seems to work fine except for the fetching from `https://cache.nixos.org` during a Nix command. I don't seem to get the error anywhere else, it just seems to occur whenever it needs to fetch from `https://cache.nixos.org`.
