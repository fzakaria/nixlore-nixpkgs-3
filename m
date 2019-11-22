From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Fri, 22 Nov 2019 10:33:54 +0000
Message-ID: <61974.c557480862@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-557480862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, you can do that. Maybe Nix could have an option `require-derivations`, although I can imagine that to give trouble as well.

As soon as we have structured attributes, the stdenv could have an output `"drv"` into which we would copy the `.attrs.json`.
