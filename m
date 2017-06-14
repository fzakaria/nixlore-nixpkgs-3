From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Wed, 14 Jun 2017 19:19:07 +0000
Message-ID: <26546.c308531640@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308531640
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaartis you can add the module to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/module-list.nix or add it to the `imports` in your configuration.nix. Then you can use it like any other module.
