From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Sat, 24 Aug 2019 03:04:45 +0000
Message-ID: <65625.c524512088@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-524512088
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, Thanks for that. Although I can't get it to work. I saved it as jupyterlab.nix, and put it in ~/.config/nixpkgs/overlays/, after creating that folder, but when I rebuild my system, nothing seems to be different; jupyterlab is still the same old version. Am I doing something wrong?
