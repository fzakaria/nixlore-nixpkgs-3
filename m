From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Thu, 05 Oct 2017 19:38:29 +0000
Message-ID: <30022.c334570296@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-334570296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add `services.xserver.desktopManager.gnome3.sessionPath = [ pkgs.gnome3.libgtop ];`.

It is a bug in GNOME Shell, probably a deep architectural flaw since it is so common.
