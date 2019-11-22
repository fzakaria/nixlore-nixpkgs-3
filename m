From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: criu package requires CONFIG_CHECKPOINT_RESTORE kernel option to work
Date: Fri, 22 Nov 2019 12:43:28 +0000
Message-ID: <3982.c557517921@nixpkgs.nixlore.dev>
In-Reply-To: <3982@nixpkgs.nixlore.dev>
References: <3982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3982#issuecomment-557517921
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Should be closable as [the module checks for that](/nixos/nixpkgs/tree/master/nixos/modules/programs/criu.nix#L19).
