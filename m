From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.20.2 -> 1.20.4
Date: Sat, 12 Oct 2019 02:41:39 +0000
Message-ID: <71011.c541276130@nixpkgs.nixlore.dev>
In-Reply-To: <71011@nixpkgs.nixlore.dev>
References: <71011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71011#issuecomment-541276130
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, other than it's pretty much enabled ubiquitously in major distros.

Meson code is like
* https://gitlab.freedesktop.org/NetworkManager/NetworkManager/blob/master/meson.build#L472

and option is described `enable polkit agent for clients`.

It seems for the autoconf buildsystem it was enabled like
* https://gitlab.freedesktop.org/NetworkManager/NetworkManager/blob/master/configure.ac#L630

if `polkit-agent-1` is present. So maybe it was enabled before?
