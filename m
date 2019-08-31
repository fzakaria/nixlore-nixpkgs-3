From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Sat, 31 Aug 2019 17:29:44 +0000
Message-ID: <67475.c526850351@nixpkgs.nixlore.dev>
In-Reply-To: <67475@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475#issuecomment-526850351
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I think the message in this PR is clear enough that only that file is backed up. In addition I think a lot of people, especially beginners, only have a single `configuration.nix` anyways.

But yeah, maybe an option like `system.copySystemConfigurationDir = ./.` would be good to implement (as already suggested in earlier issues), which would copy all of `/etc/nixos` with that value, covering a much wider range of config setups.
