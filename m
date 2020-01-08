From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Add support for installing Python eggs
Date: Wed, 08 Jan 2020 13:39:28 +0000
Message-ID: <77319.c572056048@nixpkgs.nixlore.dev>
In-Reply-To: <77319@nixpkgs.nixlore.dev>
References: <77319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77319#issuecomment-572056048
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I added it for poetry2nix to automatically do the right thing when it encounters an egg. There are legit cases where an egg might be the only option.

Hopefully not something we'd have to use more than occasionally :)
