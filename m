From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generic-builder: Use buildInputs for haskell deps
Date: Sat, 10 Jun 2017 16:03:08 +0000
Message-ID: <26480.c307574036@nixpkgs.nixlore.dev>
In-Reply-To: <26480@nixpkgs.nixlore.dev>
References: <26480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26480#issuecomment-307574036
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this change broke ~3500 builds: http://hydra.nixos.org/jobset/nixpkgs/haskell-updates
