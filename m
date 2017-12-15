From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: clarify package and module option naming
Date: Fri, 15 Dec 2017 14:00:44 +0000
Message-ID: <31668.c352012554@nixpkgs.nixlore.dev>
In-Reply-To: <31668@nixpkgs.nixlore.dev>
References: <31668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31668#issuecomment-352012554
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why the attribute name is nixUnstable and not nix-unstable.

Because `Unstable` is not part of the package name, but our suffix. Versions of the same package typically have a suffix in camel case, e.g. `chromiumDev`, `wineStaging`, `patchelfUnstable`.

There are a few such suffixes separated by a dash or underscore, but camel case is most common.
