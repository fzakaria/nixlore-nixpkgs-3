From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.10.0 -> 1.11.0, dmd: 2.081.1 -> 2.081.2, dtools: 2.081.1 -> 2.081.2
Date: Sun, 19 Aug 2018 22:49:15 +0000
Message-ID: <45355.c414161600@nixpkgs.nixlore.dev>
In-Reply-To: <45355@nixpkgs.nixlore.dev>
References: <45355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45355#issuecomment-414161600
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux build error can be ignored because there is something wrong with the build machine GrahamcOfBorg is running on.
The problem it's running into is documented in https://github.com/NixOS/nix/issues/2155 and was last seen in https://github.com/NixOS/nixpkgs/pull/44904#issuecomment-413348452

So this is ready to be merged.
