From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative management of user environments and config files
Date: Sun, 16 Feb 2014 13:26:45 +0000
Message-ID: <1750.c35196611@nixpkgs.nixlore.dev>
In-Reply-To: <1750@nixpkgs.nixlore.dev>
References: <1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1750#issuecomment-35196611
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configuration.nix` doesn't manage user environments. If you want to configure that user's environment, then the standard way to do it is to log in as `james` and install the appropriate packages by running `nix-env`.
