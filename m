From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nearly all tests: added meta section
Date: Sun, 12 Jul 2015 00:23:18 +0000
Message-ID: <8163.c120673973@nixpkgs.nixlore.dev>
In-Reply-To: <8163@nixpkgs.nixlore.dev>
References: <8163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8163#issuecomment-120673973
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**got every issue addressed and meta is now available from all tests!**

nix-instantiate --eval release.nix -A tests.networking.scripted.bond.x86_64-linux.meta.maintainers

<pre>[ "William A. Kennington III <william@wkennington.com>" ]
</pre>

nix-instantiate --eval release.nix -A tests.networking.networkd.bond.x86_64-linux.meta

<pre>{ maintainers = [ "William A. Kennington III <william@wkennington.com>" ]; position = "/home/joachim/Desktop/projects/nixos/nixpkgs/nixos/lib/testing.nix:40"; }
</pre>

nix-instantiate --eval release.nix -A tests.installer.lvm.x86_64-linux.meta.maintainers

<pre>
[ "Eelco Dolstra <eelco.dolstra@logicblox.com>" "Michael Raskin <7c6f434c@mail.ru>" "aszlig <aszlig@redmoonstudios.org>" "Domen Kozar <domen@dev.si>" "Eelco Dolstra <eelco.dolstra@logicblox.com>" "Florian Friesdorf <flo@chaoflow.net>" "Joachim Schiele <js@lastlog.de>" "Ricardo M. Correia <rcorreia@wizy.org>" "Shea Levy <shea@shealevy.com>" "William A. Kennington III <william@wkennington.com>" ]
</pre>

nix-instantiate --eval release.nix -A tests.kde4.x86_64-linux.meta.maintainers

<pre>
[ "Domen Kozar <domen@dev.si>" "Eelco Dolstra <eelco.dolstra@logicblox.com>" "Florian Friesdorf <flo@chaoflow.net>" ]
</pre>
