From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG_AGENT_INFO and SSH_AUTH_SOCK are not set globally with gnome 3.16 keyring
Date: Wed, 20 May 2015 04:11:40 +0000
Message-ID: <7891.c103749673@nixpkgs.nixlore.dev>
In-Reply-To: <7891@nixpkgs.nixlore.dev>
References: <7891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7891#issuecomment-103749673
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some doubt about that:

$ <...some command involving gpg...>
gpg: WARNING: The GNOME keyring manager hijacked the GnuPG agent.
gpg: WARNING: GnuPG will not work properly - please configure that tool to not interfere with the GnuPG system!
Copied inria.fr to clipboard. Will clear in 45 seconds.
cassou@luz3:~$ gnome-shell --version
GNOME Shell 3.16.1
