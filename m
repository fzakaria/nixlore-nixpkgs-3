From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: wrap the executable
Date: Sat, 27 May 2017 11:23:36 +0000
Message-ID: <26151.c304446064@nixpkgs.nixlore.dev>
In-Reply-To: <26151@nixpkgs.nixlore.dev>
References: <26151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26151#issuecomment-304446064
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this because this is a "limitation" of `nix-shell`. The proper solution is either waiting for a `nix run` command or, preferably, implement a proper `buildPythonApplication` function that works somewhat like what you wrote and this https://github.com/NixOS/nixpkgs/pull/16672.
