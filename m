From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow boot in subdirectory of a partition (working, asking for agreement)
Date: Wed, 16 Jul 2014 09:54:10 +0000
Message-ID: <3111.c49143926@nixpkgs.nixlore.dev>
In-Reply-To: <3111@nixpkgs.nixlore.dev>
References: <3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3111#issuecomment-49143926
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: Can't you do this already by using `boot.loader.grub.explicitBootRoot` + `boot.loader.grub.device = "nodev"`, then just point an entry in your main grub's menu to the menu set up in the explicitBootRoot?
