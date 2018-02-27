From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Tue, 27 Feb 2018 16:05:09 +0000
Message-ID: <24717.c368929679@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-368929679
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So can we modify mkDerivation to add "man" to outputsToInstall by default/if it exists? Maybe keyed off a nixpkgs config setting?

This is a bit embarrassing, and hits users who haven't "bought" into Nix the hardest, since they don't use NixOS.

And it gets worse with every helpful commit diligently separating man pages by using multiple outputs.... :)

Are there any proposed fixes around in a branch? Let's fix this! :D
