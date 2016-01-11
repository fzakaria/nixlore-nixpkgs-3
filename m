From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK theme not used when application is run from GNOME shell activites
Date: Mon, 11 Jan 2016 20:15:12 +0000
Message-ID: <10577.c170676283@nixpkgs.nixlore.dev>
In-Reply-To: <10577@nixpkgs.nixlore.dev>
References: <10577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10577#issuecomment-170676283
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `theme-vertex` to `services.xserver.desktopManager.gnome3.sessionPath`. Does it resolve the third issue?
