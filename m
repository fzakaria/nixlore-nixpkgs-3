From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refuse to install pkgs without specified license when allowUnfree = false
Date: Tue, 24 Jul 2018 20:45:56 +0000
Message-ID: <43231.c407546166@nixpkgs.nixlore.dev>
In-Reply-To: <43231@nixpkgs.nixlore.dev>
References: <43231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43231#issuecomment-407546166
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem like a good idea, there are lot's of meta packages in nixpkgs like buildEnv which don't have (and probably shouldn't have) license information

I disagree - everything listed in all-packages.nix should have a license. This is what is reported in various tools like ```nix search```, ```nix-env -qa```, and Hydra. It's kind of weird for certain things where there are legitimately multiple licenses but in those cases you can combine them into a list .
