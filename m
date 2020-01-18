From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: suggest checking options for declarative package mgmt
Date: Sat, 18 Jan 2020 23:18:23 +0000
Message-ID: <77960.c575947256@nixpkgs.nixlore.dev>
In-Reply-To: <77960@nixpkgs.nixlore.dev>
References: <77960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77960#issuecomment-575947256
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think @trusktr's message is somewhat misleading - most of the time, just installing the package is just fine, sometimes it needs some custom dbus or udev magic, for which modules exist, but we don't have modules for all packages in nixpkgs.

I'd propose to merge @jtojnar 's version for now (as it already improves the situation quite a lot!), and if we come up with something better, do that in a follow-up PR.
