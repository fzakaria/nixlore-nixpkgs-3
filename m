From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termite sets unknown TERM variable
Date: Sun, 19 Jun 2016 22:19:32 +0000
Message-ID: <8473.c227023873@nixpkgs.nixlore.dev>
In-Reply-To: <8473@nixpkgs.nixlore.dev>
References: <8473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8473#issuecomment-227023873
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will but TERMINFO_DIRS also needs to be set to point to that folder. Right now `~/.nix-profile/etc/profile.d/nix.sh` sets a couple of environment variables but not TERMINFO_DIRS and I also don't see an extension mechanism to it.
