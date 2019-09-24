From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-8.6.5 fails to install on aarch64 (Ubuntu 18.04.2 LTS)
Date: Tue, 24 Sep 2019 19:36:24 +0000
Message-ID: <69372.c534715474@nixpkgs.nixlore.dev>
In-Reply-To: <69372@nixpkgs.nixlore.dev>
References: <69372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69372#issuecomment-534715474
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it looks like GHC does not support aarch64 (in obvious way at least) => https://github.com/ghc/ghc/blob/b2d475362b0a3d4bc8411835494a6899a8b40f4c/rts/Libdw.c#L334
