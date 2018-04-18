From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix install script errors on high sierra 10.13.4 (17E199)
Date: Wed, 18 Apr 2018 20:24:38 +0000
Message-ID: <39115.c382517531@nixpkgs.nixlore.dev>
In-Reply-To: <39115@nixpkgs.nixlore.dev>
References: <39115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39115#issuecomment-382517531
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep JAMF seems to be the biggest culprit of these things. There's probably things we can do to detect/workaround this though. Do similar installers like Homebrew, Chef, or Oh-my-zsh work out of the box?

It might actually have to do with the way we bundle our own libSystem for reproducibility reasons. Perhaps there is a way to avoid this?
