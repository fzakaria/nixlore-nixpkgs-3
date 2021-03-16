From: "andreykaipov" <andreykaipov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config does not know any libraries.
Date: Tue, 16 Mar 2021 18:58:33 +0000
Message-ID: <64530.c800524745@nixpkgs.nixlore.dev>
In-Reply-To: <64530@nixpkgs.nixlore.dev>
References: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-800524745
X-GitHub-Login: andreykaipov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this. Thought I was going crazy. Figured it must be something Nix is doing so I went searching for issues. I don't know if it's possible, but maybe `nix-env` can output a warning and link to https://nixos.wiki/wiki/FAQ/Libraries when a user tries to install libraries?

Related issue: https://github.com/NixOS/nixpkgs/issues/41825.
