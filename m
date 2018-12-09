From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] mpd: 0.20.23 -> 0.21.3
Date: Sun, 09 Dec 2018 20:41:49 +0000
Message-ID: <51766.r182993881@nixpkgs.nixlore.dev>
In-Reply-To: <51766@nixpkgs.nixlore.dev>
References: <51766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51766#pullrequestreview-182993881
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I'm not a big fan of having a hundred options for configuring packages. Why not just have a minimal and a full version? Nix doesn't need to reproduce every possible option in the build system. I know other (popular?) nixpkgs packages do this too and I wonder why.
