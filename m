From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmatrix: init at 1.0
Date: Fri, 17 Jul 2020 02:21:32 +0000
Message-ID: <62107.c659793767@nixpkgs.nixlore.dev>
In-Reply-To: <62107@nixpkgs.nixlore.dev>
References: <62107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62107#issuecomment-659793767
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup! Though it's `nix-env -iA nixos.tmatrix` on NixOS and `nix-env -iA nixpkgs.tmatrix` on non-NixOS. What works on all Nix systems is `nix-env -f '<nixpkgs>' -iA tmatrix` though.
