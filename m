From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: do not force the session
Date: Wed, 11 Dec 2019 12:45:38 +0000
Message-ID: <75489.c564523853@nixpkgs.nixlore.dev>
In-Reply-To: <75489@nixpkgs.nixlore.dev>
References: <75489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75489#issuecomment-564523853
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I want to add the script to lightdm too smiling_imp, the problem does not exist in #53843 any more.

autoLogin works reliably there though, so it would only work for the https://gitlab.gnome.org/GNOME/gdm/issues/542 case. It should verifiable work in any dm with accountsservice support.
