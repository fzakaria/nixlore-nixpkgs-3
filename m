From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP extend gitolite module to allow declarative configuration.
Date: Mon, 01 Jun 2015 02:35:53 +0000
Message-ID: <7949.c107286888@nixpkgs.nixlore.dev>
In-Reply-To: <7949@nixpkgs.nixlore.dev>
References: <7949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7949#issuecomment-107286888
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is my current configuration for gitolite which i import from my configuration.nix .
It is configured with irc-announce hook, which gets executed when a gitolite repos send changes upstream. The Hook basically just writes the changes to the configured irc-channel.

https://gist.github.com/Lassulus/f718cf8aa9f0ba504777#file-gitolite-config-nix
