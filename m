From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutated store paths
Date: Fri, 29 Jun 2018 02:22:05 +0000
Message-ID: <42739.c401227930@nixpkgs.nixlore.dev>
In-Reply-To: <42739@nixpkgs.nixlore.dev>
References: <42739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42739#issuecomment-401227930
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had permission problems too (with iproute) which ended up not being world readable. That was a real pain to fix as --check won't work and nix-delete --force ended up deleting half of my store. The easiest workaround was to mount the store as RW and fix rights with chmod.
