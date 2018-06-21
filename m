From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Thu, 21 Jun 2018 03:51:13 +0000
Message-ID: <42291.c398967825@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-398967825
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot my PR and `services.gnome3.gnome-keyring.enable = pkgs.lib.mkForce false;` don't help.
