From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refuse to install pkgs without specified license when allowUnfree = false
Date: Tue, 24 Jul 2018 23:01:45 +0000
Message-ID: <43231.c407579189@nixpkgs.nixlore.dev>
In-Reply-To: <43231@nixpkgs.nixlore.dev>
References: <43231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43231#issuecomment-407579189
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was mostly referring to making `nix-env -i` fail, since that doesn't make sense in a lot of cases. Something like making checkMeta enforce a license for derivations with a src/srcs makes more sense to me. There are things nix all-packages.nix like setup hooks that are just part of nixpkgs, and only enforcing toplevel attributes still hides other potential problems.
