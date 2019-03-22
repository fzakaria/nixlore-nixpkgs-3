From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 16:26:39 +0000
Message-ID: <57027.c475686770@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475686770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure why the auto doesn't actually yield true in our case :man_shrugging:.

We are disabling all features by default: https://github.com/NixOS/nixpkgs/blob/bf87eb815deb30582bcbd10cef7315a9759e6797/pkgs/development/tools/build-managers/meson/setup-hook.sh#L20

There were some suggestions to do the opposite.

> A bit of planning: since we now need to do a big rebuild with glib I'd suggest we do this

Sounds good.
