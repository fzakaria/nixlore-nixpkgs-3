From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sat, 21 Oct 2017 13:45:41 +0000
Message-ID: <9250.c338396312@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-338396312
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants something _waaaaaaaaaaay_ easier, then:

* immutable user envs, declared in `configuration.nix`: https://github.com/michalrus/dotfiles/blob/f5045d2910d486e0ddc59aac7ca3715259abf573/nixos-config/modules/user-profiles.nix

* very primitive dotfiles w/ “profiles” declared in `configuration.nix` (you can still use them easily on non-NixOS): https://github.com/michalrus/dotfiles/blob/bcc6d970c319568efc9ca25740d0d08f16217f6e/nixos-config/modules/dotfiles.nix

* sample usage: https://github.com/michalrus/dotfiles/blob/bcc6d970c319568efc9ca25740d0d08f16217f6e/nixos-config/machines/desktop/base-mine.nix#L156-L160

Cheers,
