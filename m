From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package build input executables not in PATH in development mode shell
Date: Tue, 21 May 2019 05:45:40 +0000
Message-ID: <59257.c494248251@nixpkgs.nixlore.dev>
In-Reply-To: <59257@nixpkgs.nixlore.dev>
References: <59257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59257#issuecomment-494248251
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does make it more complex to use `nix-shell` as a development tool. It could be better that we have a purpose built `nix-dev` designed for development and leave `nix-shell` for simulating a build environment strictly.
