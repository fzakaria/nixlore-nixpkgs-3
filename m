From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Thu, 02 Nov 2017 12:42:23 +0000
Message-ID: <19311.c341409118@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-341409118
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so It looks reasonable to use `fetchFromGitHub` internally to get Go dependencies.
We can merge this, as it's backward compatible.

@zimbatm by adding top-level `schemaVersion`, you mean that `deps.nix` should be converted to an attribute set wit `schemaVersion` in it?

@orivej I think that your proposals needs a better design or a separate PR to see better what changes needs to be done in existing Go derivations.
