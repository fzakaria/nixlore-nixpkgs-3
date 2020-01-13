From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.poetry: Inherit package from top-level
Date: Mon, 13 Jan 2020 16:02:01 +0000
Message-ID: <77629.c573736322@nixpkgs.nixlore.dev>
In-Reply-To: <77629@nixpkgs.nixlore.dev>
References: <77629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77629#issuecomment-573736322
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mixing packages from two different sets will cause trouble, we should not do that. The current status is confusing but inevitable if we want to allow poetry as build system in `python-packages.nix`.
