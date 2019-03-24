From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.superbuffer: fix build
Date: Sun, 24 Mar 2019 10:03:33 +0000
Message-ID: <58199.c475944491@nixpkgs.nixlore.dev>
In-Reply-To: <58199@nixpkgs.nixlore.dev>
References: <58199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58199#issuecomment-475944491
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Should I regenerate hackage-packages or wait it for it to be automatically generated?

You can edit `hackage-packages.nix` manually to remove the `broken = true;` from the package so that it can be built immediately. A full re-generation of the file will happen automatically soon.
