From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Mon, 28 Jan 2019 02:28:48 +0000
Message-ID: <36947.c457980855@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-457980855
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR fixing this was merged but reverted because of breakage re:packages needing `libgcc_s` and not having it.  

PR: https://github.com/NixOS/nixpkgs/pull/36948
Revert: https://github.com/NixOS/nixpkgs/commit/319ebef3a361a914fc2e3b90bc9ff66ed8d2e107

Also, found discussion of this from back in 2013:
https://nixos.org/nix-dev/2013-October/011891.html

Also in 2009:
https://nixos.org/nix-dev/2009-September/002852.html
