From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: overall update
Date: Wed, 21 Jan 2015 12:29:34 +0000
Message-ID: <5727.c70828463@nixpkgs.nixlore.dev>
In-Reply-To: <5727@nixpkgs.nixlore.dev>
References: <5727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5727#issuecomment-70828463
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the packages again and commented out all failures of `nix-env -f /path/to/your/nixpkgs -qaP -A rPackages | tail -1` in `default.nix`; now my personal package-set installs fine on my machine.
