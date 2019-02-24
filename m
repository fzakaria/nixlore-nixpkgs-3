From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Sun, 24 Feb 2019 16:49:27 +0000
Message-ID: <55958.c466793526@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466793526
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that I don't have the build error anymore, thank you !

However, the home-assistant environment is missing component dependencies.

Same as stated previously, home-assistant code has been refactored, but config is the same, which means that dependencies are not found.

For example, I have `lifx.light` declared in config, but dependencies are at the `light.lifx` key.
