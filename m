From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.purescript_0_10_1 build breaks at the test stage
Date: Tue, 15 Nov 2016 23:31:49 +0000
Message-ID: <20240.c260804739@nixpkgs.nixlore.dev>
In-Reply-To: <20240@nixpkgs.nixlore.dev>
References: <20240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20240#issuecomment-260804739
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get purescript 0.10.1 up and running by cloning the repo with the fix in, then `sudo nixos-rebuild switch -I nixpkgs=/path/to/repo`
