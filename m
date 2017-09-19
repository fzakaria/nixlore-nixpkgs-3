From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use the directory given in the ACME configuration
Date: Tue, 19 Sep 2017 05:55:59 +0000
Message-ID: <29556.c330437254@nixpkgs.nixlore.dev>
In-Reply-To: <29556@nixpkgs.nixlore.dev>
References: <29556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29556#issuecomment-330437254
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this is similar to the `directory` option in [`nixos/modules/security/acme.nix`][ac].

[ac]: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme.nix#L105-L111
