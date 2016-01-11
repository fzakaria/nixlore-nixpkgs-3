From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK theme not used when application is run from GNOME shell activites
Date: Mon, 11 Jan 2016 21:31:51 +0000
Message-ID: <10577.c170696703@nixpkgs.nixlore.dev>
In-Reply-To: <10577@nixpkgs.nixlore.dev>
References: <10577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10577#issuecomment-170696703
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, so that's why my nautilus uses adwaita. Maybe we can create a module to set themes that will then be picked up by the desktop environments? @lethalman
