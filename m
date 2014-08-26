From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Cannot set password after turning off users.mutableUsers
Date: Tue, 26 Aug 2014 11:42:16 +0000
Message-ID: <3788.c53407629@nixpkgs.nixlore.dev>
In-Reply-To: <3788@nixpkgs.nixlore.dev>
References: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788#issuecomment-53407629
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, if the password is not available from `configuration.nix` do you suggest re-building the machine in a fresh installation? The whole point of disabling mutable users is to enforce a deterministic configuration that doesn't depend on anything outside of Nix.
