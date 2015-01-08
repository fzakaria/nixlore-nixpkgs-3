From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Thu, 08 Jan 2015 15:15:20 +0000
Message-ID: <1053.c69192646@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-69192646
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short update: I did some further investigation: Installing all KDE packages and then starting akonadi succeeds. I can use kmail, kontact and so on ... everything seems to work!

After I did the `nixos-rebuild switch`, everything works. But after a reboot, the Plasma Desktop crashes after login. So it _seems_ (to me) that the akonadi server wants to start which crashes the KDE Plasma desktop. I don't know why, though.
