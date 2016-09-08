From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Thu, 08 Sep 2016 13:35:01 +0000
Message-ID: <16514.c245598778@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-245598778
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are the same format, but the old dbus would be using the new configuration files (that's what happens on reload).
