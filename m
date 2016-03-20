From: "Axiomatic-" <Axiomatic-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apulse doesnt work w/ skype
Date: Sun, 20 Mar 2016 03:22:13 +0000
Message-ID: <13895.c198839171@nixpkgs.nixlore.dev>
In-Reply-To: <13895@nixpkgs.nixlore.dev>
References: <13895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13895#issuecomment-198839171
X-GitHub-Login: Axiomatic-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not use the Skype client directly, but since it is 32-bit, do you have the 32-bit version of apulse installed? (i.e. `nix-env -iA nixos.pkgsi686Linux.apulse`) When that does not solve the issue, have you tried setting APULSE_PLAYBACK_DEVICE to set the playback device?
