From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 07:10:50 +0000
Message-ID: <31150.c341634380@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341634380
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW. generate-nix-pkg worked for this project, but generated a line src = ./ that is an error. I had to manually fix it to be src = ./.. No idea why.

I think `generate-nix-pkg` just copies the source from its command line argument to the file. If you call it with `generate-nix-pkg --source ./..`, it will copy it.
