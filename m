From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: guix
Date: Sat, 27 Aug 2022 02:07:36 +0000
Message-ID: <75669.c1229099547@nixpkgs.nixlore.dev>
In-Reply-To: <75669@nixpkgs.nixlore.dev>
References: <75669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75669#issuecomment-1229099547
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! I've made [an overlay](https://github.com/foo-dogsquared/nix-overlay-guix/) that contains the package and a NixOS module for Guix. It has successfully built against a recent revision of the source code and recently resolved [this issue](https://github.com/bqv/guix/issues/2) which means the NixOS module can now use the Nix-built package nicely (which I'm currently using).

It is still missing some things though such as [Disarchive](https://ngyro.com/software/disarchive.html) which is needed for some operations in Guix such as `guix perform-download` and as [download fallback](https://issues.guix.gnu.org/47336). It is already packaged but I cannot figure out what is the problem here.

Help wanted and appreciated in this project. Feedback on testing the service package definition and documentation is appreciated (especially code contributions ;D)!
