From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colord using Nix 2.0 expression breaks unstable-channel in NixOS 17.09
Date: Mon, 26 Mar 2018 13:06:20 +0000
Message-ID: <37863.c376158797@nixpkgs.nixlore.dev>
In-Reply-To: <37863@nixpkgs.nixlore.dev>
References: <37863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37863#issuecomment-376158797
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround doing `nix-channel --rollback` and reverting to an older version of the unstable channel.

This effectively locks my nixos-unstable channel to the version before the change to `colord`.
