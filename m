From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Wed, 14 Jun 2017 19:19:48 +0000
Message-ID: <26546.c308531820@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308531820
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or you can define the service inline in configuration.nix, as in `systemd.services.bugzilla = { ... }`.
