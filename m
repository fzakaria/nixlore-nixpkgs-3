From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarts of accountservice crashes gnome3
Date: Wed, 18 Dec 2019 23:40:35 +0000
Message-ID: <47475.c567261935@nixpkgs.nixlore.dev>
In-Reply-To: <47475@nixpkgs.nixlore.dev>
References: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475#issuecomment-567261935
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this crash and UI hang during `nixos-rebuild switch`.  I am not using `gdm` at all (I'm using `sddm`).  I'm able to recover the hung session if I can get to a terminal by running `gnome-shell --replace &`.  I left a note in [the upstream bug](https://gitlab.freedesktop.org/accountsservice/accountsservice/issues/55) with `G_MESSAGES_DEBUG=all` log output.
