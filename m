From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 22:10:12 +0000
Message-ID: <48843.c432440222@nixpkgs.nixlore.dev>
In-Reply-To: <48843@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#issuecomment-432440222
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. If you're up for it it's indeed a good occasion the change the name to `rng-tools` in **pkgs/top-level/all-packages.nix**  and add an alias for `rng_tools` in **pkgs/top-level/aliases.nix** for retrocompat

And make this package compliant with the [naming guidelines](https://nixos.org/nixpkgs/manual/#sec-package-naming)
