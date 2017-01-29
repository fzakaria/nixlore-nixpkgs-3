From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ihaskell: remove service configuration.
Date: Sun, 29 Jan 2017 15:47:08 +0000
Message-ID: <22268.c275922412@nixpkgs.nixlore.dev>
In-Reply-To: <22268@nixpkgs.nixlore.dev>
References: <22268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22268#issuecomment-275922412
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not remove `wrapper.nix` nor the `ihaskell.nix` service. Commenting them out from `module-list.nix` and `all-packages.nix` is preferable.
