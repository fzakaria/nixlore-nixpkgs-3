From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: enable networkmanagerapplet by default
Date: Wed, 26 Jun 2019 18:00:42 +0000
Message-ID: <63820.c505982586@nixpkgs.nixlore.dev>
In-Reply-To: <63820@nixpkgs.nixlore.dev>
References: <63820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63820#issuecomment-505982586
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nm-connection-editor` is just an executable the application needs and it's preferred to just hardcode the path to the executable in the source code with a patch.

It seems we've [done this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gnome-control-center/paths.patch#L108). Perhaps we missed one.
