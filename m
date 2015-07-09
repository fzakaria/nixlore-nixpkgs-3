From: "calvinchengx" <calvinchengx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Thu, 09 Jul 2015 03:37:41 +0000
Message-ID: <8451.c119804785@nixpkgs.nixlore.dev>
In-Reply-To: <8451@nixpkgs.nixlore.dev>
References: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451#issuecomment-119804785
X-GitHub-Login: calvinchengx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new problem surfaced. While postgresql does work and start up properly the first time it is installed, I am getting the same error if I shutdown my nixos instance and boot it up.

And to resolve that, I have to delete the entire `/var/db/postgresql` directory and reinstall postgresql again.  So the problem isn't solved. I am surprised we are not getting more bug reports from other users, who are using postgresql on NixOS.
