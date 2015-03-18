From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] if users.mutableUsers is false, require root password to be set
Date: Wed, 18 Mar 2015 15:54:05 +0000
Message-ID: <5329.c83031670@nixpkgs.nixlore.dev>
In-Reply-To: <5329@nixpkgs.nixlore.dev>
References: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329#issuecomment-83031670
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So nothing currently prevents you from shooting yourself in the foot, as I've just done.
I believe the NixOS manual, and the `mutableUsers` option's description should warn about this.

Would you consider reimplementing the safeguard from `nixos/modules/config/users-groups.nix` as an opt-out feature ? Locking oneself out of a machine is really annoying.
