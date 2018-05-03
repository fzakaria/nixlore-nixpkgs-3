From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anonscm.debian.org has migrated to salsa.debian.org!
Date: Thu, 03 May 2018 18:22:58 +0000
Message-ID: <39927.c386390759@nixpkgs.nixlore.dev>
In-Reply-To: <39927@nixpkgs.nixlore.dev>
References: <39927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39927#issuecomment-386390759
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should it really depend on some web deep-links? There're lots of patches maintained with the nixpkgs as far can be seen, why not just extend this practice to everything?

Well patches, especially large ones, are usually discouraged within Nixpkgs. We want good patches to be upstreamed ASAP (unless they are somehow Nix-specific). Obviously, we sometimes fail as is the case with those Debian patches. In my opinion, distros like Debian are terrible at hording huge patches. Why they do this when most maintainers would be perfectly happy to apply them upstream (if only they knew about them) is beyond me - but I guess Debian is large enough that people let them get away with it.
