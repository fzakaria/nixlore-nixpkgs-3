From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.scipy fails to build
Date: Mon, 20 Apr 2020 19:49:43 +0000
Message-ID: <76499.c616771948@nixpkgs.nixlore.dev>
In-Reply-To: <76499@nixpkgs.nixlore.dev>
References: <76499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76499#issuecomment-616771948
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected with the very awesome nix-bisect of timokau, and the regression was introduced by 1c8aba83340be3713f68410d1d273a8b15e7e007 that is https://github.com/NixOS/nixpkgs/pull/83888
