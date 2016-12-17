From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module "cupsex" is missing - HPLIP printing doesn't work.
Date: Sat, 17 Dec 2016 08:45:45 +0000
Message-ID: <21084.c267751107@nixpkgs.nixlore.dev>
In-Reply-To: <21084@nixpkgs.nixlore.dev>
References: <21084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21084#issuecomment-267751107
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I receive `/nix/store/rf43wgjnj77q17wqlvcjb5zbabfxhi92-python2.7-hplip-3.16.5` - although I recently updated to the unstable channel.

**EDIT** Hm. I have just `nix-env -e hplip` and made sure it was installed with configuration.nix - that means, the error `ImportError: No module named cupsext` doesn't occur. Interestingly, the path I receive via `nix-build '<nixpkgs>' -A hplip is still the same.

That means, the error seems to be fixed. Thanks. :)
