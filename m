From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.4.5 -> 0.6.0
Date: Wed, 15 Aug 2018 23:21:09 +0000
Message-ID: <45041.c413370147@nixpkgs.nixlore.dev>
In-Reply-To: <45041@nixpkgs.nixlore.dev>
References: <45041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45041#issuecomment-413370147
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, urbit-0.6.0 does work on NixOS 18.03

Yes, the point of the release branches is just that users can run their system in everyday use and make security updates without worrying about breaking their system or having backwards incompatible changes in their software :)

If you want the latest software (breakage included), you can change to the `nixos-unstable` channel. The option I choose is to have the os based on stable, but also install some packages from unstable. nix makes that possible. See "How can I install a package from unstable while remaining on the stable channel?" [here](https://nixos.wiki/wiki/FAQ).
