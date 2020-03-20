From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 20 Mar 2020 16:03:30 +0000
Message-ID: <81626.c601777831@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-601777831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the environment variables are necessary for the menu applet to work in Flashback and also that it works when the environment variables are set in the `gnome3.nix` module. Opened an issue for minor nit: https://gitlab.gnome.org/GNOME/gnome-flashback/issues/42

Also verified that the built-in screen locking mostly works (https://gitlab.gnome.org/GNOME/gnome-flashback/issues/43) which allows us to drop gnome-screensaver.
