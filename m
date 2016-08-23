From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Tue, 23 Aug 2016 10:48:24 +0000
Message-ID: <16514.c241694756@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-241694756
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only reload dbus since 1c39a47ac87959b2589ef797e519af96d73c27d6.

I'd like to be able to reproduce this issue, the steps are not very clear to me.

Should I deploy a plain 16.03 VM and then upgrade to nixos-unstable?
