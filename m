From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system
Date: Mon, 04 Nov 2019 06:51:42 +0000
Message-ID: <72282.c549239533@nixpkgs.nixlore.dev>
In-Reply-To: <72282@nixpkgs.nixlore.dev>
References: <72282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72282#issuecomment-549239533
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I have tried to add `${pkgs.gsettings-desktop-schemas/share` to `XDG_DATA_DIRS` in xsession and my shell profiles, but this problem is still after restarting display-manager.
