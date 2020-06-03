From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 17.5.327 -> 18.0.391
Date: Wed, 03 Jun 2020 22:03:24 +0000
Message-ID: <81113.c638485064@nixpkgs.nixlore.dev>
In-Reply-To: <81113@nixpkgs.nixlore.dev>
References: <81113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81113#issuecomment-638485064
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this, I was trying to install v18 but kept running into issues with qt5.

I just tested this commit with `version = "18.0.460";` and `sha256 = "18rbwszcks2zfn9zbax62rxmq50z9mc3h39b13jpd39qjqdd3jsd";` and the program started up.

We should maybe replace the message with something that tells the user to use `nix-prefetch-url file:///path/to/houdini-version-linux_x86_64_gcc6.3.tar.gz` since they probably won't be using the URL to SideFX's CDN.
