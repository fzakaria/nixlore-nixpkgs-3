From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vagrant: build and install vagrant-libvirt plugin
Date: Mon, 17 Dec 2018 10:19:53 +0000
Message-ID: <52413.rc242091340@nixpkgs.nixlore.dev>
In-Reply-To: <52413.rc242090545@nixpkgs.nixlore.dev>
References: <52413@nixpkgs.nixlore.dev> <52413.rc242090545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52413#discussion_r242091340
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/0004-Support-system-installed-plugins.patch b/pkgs/development/tools/vagrant/0004-Support-system-installed-plugins.patch
> @@ -0,0 +1,96 @@
> +From: Antonio Terceiro <terceiro@debian.org>

No, it's from Debian: https://sources.debian.org/src/vagrant/2.1.5+dfsg-1/debian/patches/0004-Support-system-installed-plugins.patch/

I made a couple of modifications to make it work with Nix.
