From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.13 -> 3.3.14
Date: Sun, 22 Apr 2018 18:04:17 +0000
Message-ID: <39337.c383400440@nixpkgs.nixlore.dev>
In-Reply-To: <39337@nixpkgs.nixlore.dev>
References: <39337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39337#issuecomment-383400440
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @typetetris @dtzWill let me know if there's anything in particular I should be testing.  I have a non-standard location nix store and noticed this one is now refusing to build if you skip the Hydra cache, since upstream appears to have moved.
