From: "renatoGarcia" <renatoGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 16:17:43 +0000
Message-ID: <45730.c417715066@nixpkgs.nixlore.dev>
In-Reply-To: <45730@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#issuecomment-417715066
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Snakemake is more a standalone application that a Python library. IMO it should be better placed at `pkgs/applications/science/misc/snakemake/` for example that at `pkgs/development/python-modules/snakemake/`.
