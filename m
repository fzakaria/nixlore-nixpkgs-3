From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox 5.2.8 gui segfaults
Date: Wed, 04 Apr 2018 14:30:48 +0000
Message-ID: <38139.c378620451@nixpkgs.nixlore.dev>
In-Reply-To: <38139@nixpkgs.nixlore.dev>
References: <38139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38139#issuecomment-378620451
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by removing my `~/.nix-profile` and `~/.nix-defexpr` folder. Not sure if it's a good idea though.
