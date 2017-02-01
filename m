From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus service: use /etc/dbus-1 for configuration
Date: Wed, 01 Feb 2017 15:51:19 +0000
Message-ID: <22343.c276693953@nixpkgs.nixlore.dev>
In-Reply-To: <22343@nixpkgs.nixlore.dev>
References: <22343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22343#issuecomment-276693953
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your concern about system.d and /run/current-system/sw/share in general goes away if we remove our change of datadir to /run/current-system/sw/share -- then D-Bus will read its configuration files from $out which seems the best way to me.

Yes, indeed. Lets keep it like this, and try to push the datadir change later.
