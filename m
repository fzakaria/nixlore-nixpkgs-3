From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh authentification passphrase request
Date: Thu, 28 May 2015 00:11:55 +0000
Message-ID: <8028.c106118028@nixpkgs.nixlore.dev>
In-Reply-To: <8028@nixpkgs.nixlore.dev>
References: <8028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8028#issuecomment-106118028
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this would be the the way to avoid ssh-askpass gui if you want to:
https://github.com/NixOS/nixpkgs/blob/4b109071524766c53910481cfb1894cbfcd366f4/nixos/modules/programs/ssh.nix#L29L33
https://github.com/NixOS/nixpkgs/blob/21247699ad1bbd7195a78693c23361a6a7600d77/pkgs/applications/version-management/git-and-tools/git/default.nix#L120L132
