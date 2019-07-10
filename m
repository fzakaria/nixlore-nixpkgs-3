From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `private` option to `fetchFromGitLab`
Date: Wed, 10 Jul 2019 06:05:58 +0000
Message-ID: <43583.c509921959@nixpkgs.nixlore.dev>
In-Reply-To: <43583@nixpkgs.nixlore.dev>
References: <43583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43583#issuecomment-509921959
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srghma found this thread while trying to figure out `fetchGit`. Right now I get `Could not create directory '/var/empty/.ssh'. Host key verification failed. fatal: Could not read from remote repository.`

:/. Any tips?

Edit: I'm trying `nix-shell -p python3Packages.myPackageFromOverlay` from my user account, with the correct key in ~/.ssh/id_rsa. Also happens for `nix-build` from my user account.
