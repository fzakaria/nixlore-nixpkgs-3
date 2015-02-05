From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable static libraries in "gmp" to allow static linking of Haskell programs.
Date: Thu, 05 Feb 2015 23:27:07 +0000
Message-ID: <5855.c73152387@nixpkgs.nixlore.dev>
In-Reply-To: <5855@nixpkgs.nixlore.dev>
References: <5855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5855#issuecomment-73152387
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @vcunat, the patch now does the opposite of what I originally thought would be best: instead of disabling static `gmp` linking support in the Haskell package set, we now enable it everywhere, thus ending the dichotomy between the Haskell ecosystem and the rest of Nixpkgs.
