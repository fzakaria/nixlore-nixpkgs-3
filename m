From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: enable overriding configuration.nix
Date: Thu, 08 Aug 2019 13:47:24 +0000
Message-ID: <66327.c519525235@nixpkgs.nixlore.dev>
In-Reply-To: <66327@nixpkgs.nixlore.dev>
References: <66327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66327#issuecomment-519525235
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  So the existence of this option would make future changes to nixos-generate-config much harder.

That's true. I did make `system.nixos-generate-config.configuration` an `internal` option so that it doesn't show up in the documentation. 

I could add to the option description: 

> We don't guarantee any backward compatibly. Use at your own risk!
