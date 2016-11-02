From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Was exercism dropped from nixpkgs?
Date: Wed, 02 Nov 2016 11:15:37 +0000
Message-ID: <19597.c257836726@nixpkgs.nixlore.dev>
In-Reply-To: <19597@nixpkgs.nixlore.dev>
References: <19597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19597#issuecomment-257836726
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. It's ok, add some meta to it like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/deis/default.nix#L28
2. (+ 3) There's no difference for libs/exec in `buildGoPackage` now and I think that it could be a good move to change it to `buildGoApplication` like `buildPythonApplication` that won't prefix app name.
