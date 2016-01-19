From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 19:26:47 +0000
Message-ID: <12481.c172959138@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172959138
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra but the point is that these NixOS modules exist (among other things) to provide the "standard nix impure environment" to any nixpkgs stuff running under NixOS. Given that nixpkgs can't commit to a coreutils /usr/bin/env, I don't see why NixOS would go out of its way to ensure that we adhere to a stricter standard.
