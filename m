From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add gnome-shell xdg portal
Date: Mon, 09 Sep 2019 23:53:29 +0000
Message-ID: <68390.c529710763@nixpkgs.nixlore.dev>
In-Reply-To: <68390@nixpkgs.nixlore.dev>
References: <68390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68390#issuecomment-529710763
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also only used for sandboxed applications
> If a sandboxed app requests access to some system resource (camera,
microphone, location), the portal frontend needs to ask the user
for permission. In GNOME, we want this to be a system modal dialog,
so provide an org.freedesktop.impl.portal.access implementation
that exposes a generic system modal permission dialog on the bus.

So likely there was no access dialog working with flatpak apps before this change.
