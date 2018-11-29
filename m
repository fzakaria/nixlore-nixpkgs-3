From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Thu, 29 Nov 2018 17:50:59 +0000
Message-ID: <51179.c442929264@nixpkgs.nixlore.dev>
In-Reply-To: <51179@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#issuecomment-442929264
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glom` is also a cli tool. Is that meant to be used exclusively for certain purposes?

If so, we need to add an attribute to `all-packages.nix` using `toPythonApplication`.
A better explanation can be seen in the python section of the nixpkgs manual.
