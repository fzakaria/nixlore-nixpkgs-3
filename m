From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.libffi fails in test suite
Date: Wed, 12 Feb 2020 12:46:26 +0000
Message-ID: <79863.c585188977@nixpkgs.nixlore.dev>
In-Reply-To: <79863@nixpkgs.nixlore.dev>
References: <79863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79863#issuecomment-585188977
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that removing the [`autoreconfHook` from `expect`'s `nativeBuildInputs`](https://github.com/NixOS/nixpkgs/blob/91801c0b45e2d667a77c7ce4332ec30a0715d036/pkgs/tools/misc/expect/default.nix#L13) prevents the `pkgsMusl.libffi` test failure.
