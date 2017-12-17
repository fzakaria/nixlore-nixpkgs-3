From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Sun, 17 Dec 2017 20:23:46 +0000
Message-ID: <32730.c352282611@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-352282611
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `strace nm-applet` I get:
https://gist.github.com/Gerschtli/4a35a52faa9b8b090379e387a83ec5bb

My current setup:
```
$> echo $XDG_DATA_DIRS                    
/run/opengl-driver/share:/etc/per-user-pkgs/tobias/share:/home/tobias/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```
