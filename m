From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Sun, 07 Jun 2015 16:08:03 +0000
Message-ID: <8204.c109767187@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-109767187
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, after merging this (assuming we do), I'd probably want to go back and change the various `<nixpkgs/...>` imports back to `modulesPath`. I've run into lots of confusing issues due to those `NIX_PATH` imports floating around in nixpkgs.
