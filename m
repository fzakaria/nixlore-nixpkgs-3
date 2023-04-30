From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Sun, 30 Apr 2023 15:54:06 +0000
Message-ID: <12757.c1529059182@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-1529059182
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/118100 only fixed this partially:

> **Known limitation:** On installations to /etc/profiles/per-user, the list of applications gets updated, but Shell fails to find the icons for new applications. This is the case when installing them declaratively through home-manager's NixOS module. Other methods, such as ad-hoc via nix-env/nix profile install work fine.

Upstream bug: https://gitlab.gnome.org/GNOME/glib/-/issues/144
