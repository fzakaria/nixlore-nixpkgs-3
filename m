From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set LoaderSystemToken EFI variable: Invalid argument
Date: Tue, 10 Dec 2019 22:53:12 +0000
Message-ID: <75457.c564296514@nixpkgs.nixlore.dev>
In-Reply-To: <75457@nixpkgs.nixlore.dev>
References: <75457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75457#issuecomment-564296514
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this problem isolated to changing shells? Your issue's title suggests that `nixos-rebuild switch` is not persisting changes when rebooting, but your examples are only about changing the shell. What about other changes? Do they not persist as well?
