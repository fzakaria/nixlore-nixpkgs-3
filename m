From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Fri, 05 Apr 2019 12:10:22 +0000
Message-ID: <53631.c480252460@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-480252460
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME 3.32 (#57027) moved the panel from Totem to Nautilus so now we are adding the plugins to `buildInputs`. Unfortunately, this bloats Nautilus even for people who do not need this.

Also we are only adding base for now. We will probably need to add more codecs for this to be useful.
