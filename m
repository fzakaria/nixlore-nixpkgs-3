From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error using haskellPackages.shellFor with overrideAttrs
Date: Sun, 17 Jun 2018 10:22:51 +0000
Message-ID: <42125.c397869158@nixpkgs.nixlore.dev>
In-Reply-To: <42125@nixpkgs.nixlore.dev>
References: <42125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42125#issuecomment-397869158
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this issue was fixed by #40266. I applied changes from #40710 to the `nixos-18.03` branch and it worked. Currently, I don't have fast enough internet connection to test the master branch, airport wifi and Nix are incompatible :)

We can probably switch to commit with the fix for now. Sorry for the noise.
