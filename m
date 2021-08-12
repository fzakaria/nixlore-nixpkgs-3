From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPostgres rPackage error
Date: Thu, 12 Aug 2021 18:40:59 +0000
Message-ID: <46208.c897880041@nixpkgs.nixlore.dev>
In-Reply-To: <46208@nixpkgs.nixlore.dev>
References: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208#issuecomment-897880041
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be simplified to:

`nix-build https://github.com/nixos/nixpkgs/archive/ad6e733d633802620b5eec9be91e837973eac18a.tar.gz -A rPackages.RPostgres` fails and
`nix-build https://github.com/nixos/nixpkgs/archive/master.tar.gz -A rPackages.RPostgres` works

I'm asking on Matrix if people have a suggestion for what happend.
