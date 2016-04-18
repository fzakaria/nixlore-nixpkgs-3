From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Mon, 18 Apr 2016 09:51:47 +0000
Message-ID: <14789.c211304052@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-211304052
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a range of nixpkgs commits when Grub was broken. Try to edit the grub when you boot and prepend `/nix/store` to all the hash parts you see for a single entry to boot.

And when you boot, please write `nixos-version` here so we can see if you're really using the old commit or something is really broken.
