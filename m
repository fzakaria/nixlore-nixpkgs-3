From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] let generate-cran-packages.R complete without needing to download the whole CRAN
Date: Thu, 26 Feb 2015 11:09:17 +0000
Message-ID: <6566.c76160472@nixpkgs.nixlore.dev>
In-Reply-To: <6566@nixpkgs.nixlore.dev>
References: <6566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6566#issuecomment-76160472
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you checked that all entries in `cran-packages.nix` still evaluate, i.e. by running `nix-env -qaP -A rPackages`?
