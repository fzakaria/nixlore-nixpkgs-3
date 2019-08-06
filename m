From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 10:09:49 +0000
Message-ID: <65690.c518605515@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518605515
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't switching nixos containers to `types.submodule` help here a bit too? we would at least not pay the price of evaluating `pkgs` over and over again I think?
