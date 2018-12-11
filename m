From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lightdm-gtk-greeter: make it overridable by other greeters
Date: Tue, 11 Dec 2018 06:24:09 +0000
Message-ID: <44926.c446086924@nixpkgs.nixlore.dev>
In-Reply-To: <44926@nixpkgs.nixlore.dev>
References: <44926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926#issuecomment-446086924
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this PR. I removed `services.xserver.displayManager.lightdm.greeters.gtk.enable = mkDefault false` in `lightdm-greeters/enso-os.nix` as well as `lightdm-greeters/mini.nix`.
