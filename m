From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Store SSH fingerprints as part of configuration
Date: Mon, 18 Jul 2016 12:31:42 +0000
Message-ID: <17064.c233315311@nixpkgs.nixlore.dev>
In-Reply-To: <17064@nixpkgs.nixlore.dev>
References: <17064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17064#issuecomment-233315311
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea. Does the KnownHosts configuration do it for you? https://github.com/NixOS/nixpkgs/blob/release-16.03/nixos/modules/programs/ssh.nix#L105-L139
