From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Sun, 04 Sep 2016 16:25:47 +0000
Message-ID: <16514.c244612860@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-244612860
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system.conf` is a dummy file, let's keep it there for at least one more release not to cause any troubles.

Testing partial revert of https://github.com/NixOS/nixpkgs/commit/68a4a6df3971d66aa988bba680351a30fbadbed3
