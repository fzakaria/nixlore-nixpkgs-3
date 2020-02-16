From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Sun, 16 Feb 2020 03:20:31 +0000
Message-ID: <64922.c586664267@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-586664267
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My general installation practice writes over /etc/nixos/configuration.nix with a git checkout so, yes, I did miss this.  Could we add this to the description on NixOS options?  In that description it says this doesn't need to stick around and can be deleted (at least that's how I read it).  This is also getting off-topic so let me know if another issue or other media would be appropriate.
