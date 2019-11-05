From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system
Date: Tue, 05 Nov 2019 03:52:12 +0000
Message-ID: <72282.c549651957@nixpkgs.nixlore.dev>
In-Reply-To: <72282@nixpkgs.nixlore.dev>
References: <72282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72282#issuecomment-549651957
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtobin Thanks, it can work now. I get a reference from [here](https://github.com/NixOS/nixpkgs/blob/2e87260fafdd3d18aa1719246fd704b35e55b0f2/pkgs/applications/misc/joplin-desktop/default.nix#L16).

And I write a script to automatically export these variables of gtk and gsettings-schemas which are linked by appimage).
