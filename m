From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK theme not used when application is run from GNOME shell activites
Date: Thu, 14 Jan 2016 13:50:05 +0000
Message-ID: <10577.c171649136@nixpkgs.nixlore.dev>
In-Reply-To: <10577@nixpkgs.nixlore.dev>
References: <10577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10577#issuecomment-171649136
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that i am now using the arc-gtk-theme, but the issue reported originally still applies.

Adding arc-gtk-theme to `services.xserver.desktopManager.gnome3.sessionPath` does not solve the issue. Any other ideas?
