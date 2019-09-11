From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do not use appendToName in all-packages.nix
Date: Wed, 11 Sep 2019 19:36:25 +0000
Message-ID: <68519.c530532957@nixpkgs.nixlore.dev>
In-Reply-To: <68519@nixpkgs.nixlore.dev>
References: <68519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68519#issuecomment-530532957
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vast majority that I quickly checked should simply use `overrideAttrs` or, in line with my previous comment, we should use `overrideAttrs` in `updateName`.
