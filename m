From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current ghc-8.8.3 has been corrupted in Hydra cache
Date: Wed, 01 Apr 2020 16:47:56 +0000
Message-ID: <83971.c607364490@nixpkgs.nixlore.dev>
In-Reply-To: <83971@nixpkgs.nixlore.dev>
References: <83971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83971#issuecomment-607364490
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that `~/.cache/nix/binary-cache-*.sqlite` contained a wrong/corrupted hash for some reason. Maybe it got confused by the hash for the same store path from a different binary cache, or something.
