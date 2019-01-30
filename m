From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Wed, 30 Jan 2019 15:53:20 +0000
Message-ID: <54739.c458996106@nixpkgs.nixlore.dev>
In-Reply-To: <54739@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#issuecomment-458996106
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thanks for your patience !
@andir AFAIK, those packages don't need very recent versions of their dependencies, so I'd guess it should not be too hard to backport. If there is a problem with a dependency, you can always add more overrides to `pkgs/servers/syncserver/default.nix`.
