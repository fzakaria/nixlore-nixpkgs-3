From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't fail if env-vars cannot be written to
Date: Mon, 02 Nov 2015 15:09:29 +0000
Message-ID: <10262.c153046964@nixpkgs.nixlore.dev>
In-Reply-To: <10262@nixpkgs.nixlore.dev>
References: <10262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10262#issuecomment-153046964
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't you change `pkgs/stdenv/generic/setup.sh` as well? Changing `builderDefs` won't fix this for many packages.

BTW, I think we can also just remove `env-vars`, since I don't think anybody uses this.
