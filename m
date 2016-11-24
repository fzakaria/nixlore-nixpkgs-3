From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm2nix
Date: Thu, 24 Nov 2016 10:32:10 +0000
Message-ID: <20601.c262743347@nixpkgs.nixlore.dev>
In-Reply-To: <20601@nixpkgs.nixlore.dev>
References: <20601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20601#issuecomment-262743347
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless we have other packages depending on the Elm packages it's fine keeping it entirely separate from Nixpkgs. As soon as Nixpkgs packages do depend on the Elm packages we might start using `fetchTarball` with hash.
