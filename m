From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP/RFC: stdenv: deprecate passing a string for configureFlags
Date: Sun, 29 May 2016 13:35:13 +0000
Message-ID: <15799.c222360921@nixpkgs.nixlore.dev>
In-Reply-To: <15799@nixpkgs.nixlore.dev>
References: <15799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-222360921
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently very hard to do deprecation warnings in Nix (we don't have a good way), for example those will show up in `nix-env -qa`. I advise an issue is opened like https://github.com/NixOS/nixpkgs/issues/4491 and once we've removed them, we can prohibit the string.
