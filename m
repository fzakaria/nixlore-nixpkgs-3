From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Wed, 10 Aug 2016 16:10:46 +0000
Message-ID: <17631.c238917509@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-238917509
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that you point that out, @domenkozar, it seems like with the thing I'm describing, the tarball could contain one attribute per `system`, which would then serve up the correct instructions based on the actual Nix that's evaluating it.

Again, not something we need to do now, but it'll cut out one potential human screwup eventually 🐱
