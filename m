From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow to install nix under custom NIX_STORE_DIR
Date: Thu, 04 Jan 2018 07:28:54 +0000
Message-ID: <10472.c355215919@nixpkgs.nixlore.dev>
In-Reply-To: <10472@nixpkgs.nixlore.dev>
References: <10472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10472#issuecomment-355215919
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have (official) instructions for this somewhere. I found the (unofficial) wiki https://nixos.wiki/wiki/Nix_Installation_Guide but the instructions about `proot` don't work: https://github.com/proot-me/PRoot/issues/133. Also, chroot guide didn't work (the system didn't support it) and the following instructions also had issues with proot: https://gist.github.com/mbbx6spp/4f467adb4e0133063fd87e264c6b9f78#file-homedir_install-sh.

Related: https://github.com/NixOS/nixpkgs/issues/13185
