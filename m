From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk8 compile statically
Date: Sun, 26 Apr 2020 07:10:14 +0000
Message-ID: <85902.c619498907@nixpkgs.nixlore.dev>
In-Reply-To: <85902@nixpkgs.nixlore.dev>
References: <85902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85902#issuecomment-619498907
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that's not a helpful advice but still: why aren't you using https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/static.nix ? At least to place there the dependencies you override... And there's also `pkgsStatic`.
