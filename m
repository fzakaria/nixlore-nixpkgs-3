From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Thu, 07 Jun 2018 17:24:16 +0000
Message-ID: <41627.c395500438@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395500438
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try removing pname & version from attrs in python here:

@matthewbauer Actually, that also seems to break things:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cryptography/default.nix#L25
