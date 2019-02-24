From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Sun, 24 Feb 2019 17:16:33 +0000
Message-ID: <55958.c466795960@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466795960
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can surely try, but I am not sure how I should proceed :

1. should I define a new option for `home-assistant` package that populates `extraPackages` to all packages referenced in `component-packages.nix` 
2. or should I call the `home-assistant` package with all packages referenced in `component-packages.nix` (in a new file next to `home-assistant/default.nix`), and call it in a new `callPackage` in `all-packages.nix`.

Which option do you think is best ?
