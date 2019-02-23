From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: split into versions (major releases)
Date: Sat, 23 Feb 2019 06:38:05 +0000
Message-ID: <56159.r207098385@nixpkgs.nixlore.dev>
In-Reply-To: <56159@nixpkgs.nixlore.dev>
References: <56159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56159#pullrequestreview-207098385
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMO the Postgres example is quite complex as it provides access to create sub-packages under `postgresqlPackages` (or `postgresql.pkgs`), take a look at the sub-packages [here](https://github.com/NixOS/nixpkgs/blob/309c6d315bf6b5376ddc2f9d57a0c8b2ab1b4825/pkgs/servers/sql/postgresql/packages.nix). The terraform example is pretty straightforward, you don't even need the `pluggable` function.
