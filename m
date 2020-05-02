From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Sat, 02 May 2020 00:27:28 +0000
Message-ID: <85982.c622630457@nixpkgs.nixlore.dev>
In-Reply-To: <85982@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#issuecomment-622630457
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the actual format of the version string is fairly irrelevant as far as Nix is concerned. When `nix-env` checks for upgrades I think it just checks if the version is different, not if it's considered newer, because the assumption is whatever's in the nixpkgs channel is the latest known version.
