From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chef-dk is broken and missing some utils
Date: Wed, 09 Feb 2022 13:05:15 +0000
Message-ID: <70171.c1033740165@nixpkgs.nixlore.dev>
In-Reply-To: <70171@nixpkgs.nixlore.dev>
References: <70171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70171#issuecomment-1033740165
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heyho,
any updates on this? :)

I finally also migrated my work laptop to NixOS and just ran into this because the `berks` binary is missing.

I am not at all experienced with neither Nix or NixOS but just renaming `pname` to `name` in the default.nix appears to  fix the problem, the presence of the version variable apparently doesn't have any impact on the result.
