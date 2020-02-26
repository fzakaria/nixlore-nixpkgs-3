From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNS3 GUI doesn't launch
Date: Wed, 26 Feb 2020 19:06:33 +0000
Message-ID: <81048.c591589888@nixpkgs.nixlore.dev>
In-Reply-To: <81048@nixpkgs.nixlore.dev>
References: <81048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81048#issuecomment-591589888
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it appears the fix was very simple. I am new to Nix and NixOS so I mistakenly looked at the nixpkgs master branch where setuptools was already added to the build which confused me.
