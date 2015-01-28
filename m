From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken haskellng pkg
Date: Wed, 28 Jan 2015 22:23:54 +0000
Message-ID: <6038.c71929570@nixpkgs.nixlore.dev>
In-Reply-To: <6038@nixpkgs.nixlore.dev>
References: <6038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6038#issuecomment-71929570
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a package is broken, then you can mark it so in `configuration-common.nix` using the `markBroken` or `markBrokenVersion` functions. A good example is at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix#L110. Does that help?
