From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Paket2Nix-1.0.2.0
Date: Mon, 25 Jul 2016 22:26:02 +0000
Message-ID: <11158.c235105256@nixpkgs.nixlore.dev>
In-Reply-To: <11158@nixpkgs.nixlore.dev>
References: <11158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11158#issuecomment-235105256
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krgn, I would suggest looking at `dotnet-packages.nix`, which already contains some of the packages that are in your PR. Instead of reincluding them in a different format, I would suggest adding the ones that you are missing, building from source when possible, from Nuget when not.
