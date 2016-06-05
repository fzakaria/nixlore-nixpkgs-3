From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secp256k1: init (native lib, and python ffi bindings at 0.12.1)
Date: Sun, 05 Jun 2016 08:21:53 +0000
Message-ID: <15979.c223799630@nixpkgs.nixlore.dev>
In-Reply-To: <15979@nixpkgs.nixlore.dev>
References: <15979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15979#issuecomment-223799630
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also able to build it locally, while using `nix.Sandbox`. The script already has a shebang, so instead of using `sh` try `./`.

Furthermore, the Python package is missing a dependency.
