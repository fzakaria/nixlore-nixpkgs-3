From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-8.6.5 fails to install on aarch64 (Ubuntu 18.04.2 LTS)
Date: Tue, 24 Sep 2019 19:41:29 +0000
Message-ID: <69372.c534717202@nixpkgs.nixlore.dev>
In-Reply-To: <69372@nixpkgs.nixlore.dev>
References: <69372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69372#issuecomment-534717202
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe libdw can be disabled with USE_LIBDW, for example.
