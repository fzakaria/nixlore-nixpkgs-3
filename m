From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation on finding/getting an editor after installation
Date: Fri, 05 Jun 2020 09:47:42 +0000
Message-ID: <25376.c639375558@nixpkgs.nixlore.dev>
In-Reply-To: <25376@nixpkgs.nixlore.dev>
References: <25376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25376#issuecomment-639375558
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should include nano in our `configuration.nix` that we generate.

Would
https://github.com/NixOS/nixpkgs/blob/c9057b3751a604ba009a85acc45dde06c919886e/nixos/modules/installer/tools/tools.nix#L125-L127
be the right place to change that?
