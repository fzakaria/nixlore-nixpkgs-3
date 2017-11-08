From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.5.1 -> 1.5.2
Date: Wed, 08 Nov 2017 04:42:16 +0000
Message-ID: <31379.c342709259@nixpkgs.nixlore.dev>
In-Reply-To: <31379@nixpkgs.nixlore.dev>
References: <31379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31379#issuecomment-342709259
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, indeed it has been updated in #31259. The comment is not particularly useful since you (1) can always update the version, alter the hash a bit, try to build the package and copy the hash from the hash mismatch error, (2) can often update the version and compute the hash with e.g. `nix-prefetch-url '<nixpkgs>' -A elixir.src`, and adding a comment about this generic technique into that file would be out of place.
