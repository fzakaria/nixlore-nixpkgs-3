From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Thu, 13 Feb 2020 08:16:23 +0000
Message-ID: <77290.c585605416@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-585605416
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to install a package from my local repository? `nix-build ./nixpkgs -A kwallet-pam` works, but what's next? Should I install everything from my local repo using `nixos-rebuild -I nixpkgs=$NIXPKGS switch` while trying to find why the package crashes on every reboot? Or is there an option to only install the kwallet-pam package with different versions?

Would `nix-env -f ./nixpkgs -iA kwallet-pam` work?
