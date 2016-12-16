From: "cloudhan" <cloudhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build subversion-1.9.4
Date: Fri, 16 Dec 2016 02:27:56 +0000
Message-ID: <21091.c267501948@nixpkgs.nixlore.dev>
In-Reply-To: <21091@nixpkgs.nixlore.dev>
References: <21091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21091#issuecomment-267501948
X-GitHub-Login: cloudhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgot to mention I do not use NixOS cause I am not the admin of the server. And nix is installed in my home dir to walkaround requiring `sudo` to install pkgs.
I just use `NIX_MIRRORS_apache nix-env -i blah_blah` to temporarily walk around this issue, but I think you need to fix this just by reordering the mirror list in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix
