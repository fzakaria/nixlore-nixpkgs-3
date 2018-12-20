From: "nornagon" <nornagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: don't daemonize
Date: Thu, 20 Dec 2018 16:29:19 +0000
Message-ID: <52554.c449056209@nixpkgs.nixlore.dev>
In-Reply-To: <52554@nixpkgs.nixlore.dev>
References: <52554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52554#issuecomment-449056209
X-GitHub-Login: nornagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken in 18.09, but I don't know what the backport policy is here :) It's fixable in `configuration.nix` by overriding `args`.
