From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Wed, 08 Feb 2017 10:56:06 +0000
Message-ID: <21991.c278296156@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278296156
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus @7c6f434c: This commit breaks the pgp card feature of my yubikey on my system ("gpg: OpenPGP card not available: No such device"). Reverting the commit and rebuilding my system instantly fixes the issue.

At the moment I do not have the time to debug this properly but wanted to let you know that there might be an issue.
