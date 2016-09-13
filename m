From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxmaxima missing hicolor icon theme?
Date: Tue, 13 Sep 2016 08:45:30 +0000
Message-ID: <18479.c246615710@nixpkgs.nixlore.dev>
In-Reply-To: <18479@nixpkgs.nixlore.dev>
References: <18479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18479#issuecomment-246615710
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For applications to find gtk themes, I had to set: `GTK_DATA_PREFIX=/run/current-system/sw`
as environment variable in `environment.variables` in `/etc/nixos/configuration.nix`  (where `gnome3.adwaita-icon-theme` is in my systemPackages)
