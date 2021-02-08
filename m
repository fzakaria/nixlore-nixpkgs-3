From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Mon, 08 Feb 2021 14:07:44 +0000
Message-ID: <69414.c775174806@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-775174806
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the /var/lib/machines/<name> subdirectory supposed to contain an image of the container?

In our case the paths of the container's `/` are stored there. The directories and files that I create here are necessary since `systemd-nspawn` refuses to start otherwise.

> In fact, I procrastinated this far too long because of other duties, but - interesting coincidence btw :D - I resumed my work last week

For everyone who's interested, a WIP state can be found at https://github.com/Ma27/nixpkgs/commits/networkd-containers.

I'm still planning to write an RFC, though that'll be happening in spring or later as I'm rather busy with other stuff as well at the moment.
