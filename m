From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get rid of `eurosign`
Date: Sun, 14 Jan 2018 20:18:28 +0000
Message-ID: <33847.c357539037@nixpkgs.nixlore.dev>
In-Reply-To: <33847@nixpkgs.nixlore.dev>
References: <33847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33847#issuecomment-357539037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of

    nix-shell -p gnome3.dconf --run "dconf read /org/gnome/desktop/input-sources/xkb-options"
