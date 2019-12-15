From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 4.1.0 -> 5.0.0
Date: Sun, 15 Dec 2019 09:30:36 +0000
Message-ID: <74988.c565792374@nixpkgs.nixlore.dev>
In-Reply-To: <74988@nixpkgs.nixlore.dev>
References: <74988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74988#issuecomment-565792374
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> scikits-odes 2.5.0 was released, which should work with sundials 4.1.
> 
> There were plans on removing `pkgs/development/libraries/sundials/3.x.nix`, meaning this would bump sundials for scikits-odes, too.
> @idontgetoutmuch did you check if scikits-odes builds with sundials 5.x, too?

It does *not* build with sundials 5.0 - the maintainer(s) of scikits-odes will need to do something as the directory structure / naming conventions have changed. See https://github.com/bmcage/odes/issues/98#issuecomment-565792712.
