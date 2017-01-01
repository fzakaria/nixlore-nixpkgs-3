From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Sun, 01 Jan 2017 23:03:04 +0000
Message-ID: <21566.c269923641@nixpkgs.nixlore.dev>
In-Reply-To: <21566@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#issuecomment-269923641
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the `/etc/hostname` file to identify my machine and load a specific configuration file from my centralized configuration repository, e.g. have a look at https://git.joko.gr/joko/etc-nixos/src/master/configuration.nix#L4 (idea taken from @nathan7's configuration files).

Would this change cause any issues on my setups?
