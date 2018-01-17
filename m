From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get rid of `eurosign`
Date: Wed, 17 Jan 2018 07:06:30 +0000
Message-ID: <33847.c358216422@nixpkgs.nixlore.dev>
In-Reply-To: <33847@nixpkgs.nixlore.dev>
References: <33847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33847#issuecomment-358216422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, you can use `nix-shell -p gnome3.dconf --run "dconf reset /org/gnome/desktop/input-sources/xkb-options"`.
