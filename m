From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimUtils.buildVimPluginFrom2Nix throw error: infinite recursion encountered, at undefined position
Date: Sat, 14 Jul 2018 02:07:43 +0000
Message-ID: <43455.c404991321@nixpkgs.nixlore.dev>
In-Reply-To: <43455@nixpkgs.nixlore.dev>
References: <43455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43455#issuecomment-404991321
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one thing I noticed that if I change the vimrc derivation attribute name in the config.nix to myvimrc vimUtils.buildVimPluginFrom2Nix does not throw an error. I was trying to check why it happens (looking at buildVimPluginFrom2Nix implementation) but I could not figure out why.
