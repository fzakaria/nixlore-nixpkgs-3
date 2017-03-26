From: "crocket" <crocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Sun, 26 Mar 2017 14:20:53 +0000
Message-ID: <24346.c289287521@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-289287521
X-GitHub-Login: crocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you recommend a potential approach to obtaining a non-systemd NixPkgs-based system without spending too much time in the near future? I have yet to learn Nix and NixOS, so I may not understand.

I just looked in `/usr/share/systemd/system` on my ArchLinux system, and I was scared by hundreds of init scripts in it.
Porting them manually alone would be a huge load of work. Anything that doesn't involve such a huge load of work is welcome.

Are there Instructions like http://systemd-free.org/migrate.php or http://systemd-free.org/install.php?
