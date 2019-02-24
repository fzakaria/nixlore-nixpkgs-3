From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Sun, 24 Feb 2019 16:59:51 +0000
Message-ID: <55958.c466794418@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466794418
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, at the moment, I am using manual config because I am testing home-assistant, using  `customize.yaml` and the automation editor, so I have manually set the `extraPackages`.

Do you think we could add a `home-assistant` package (something like `home-assistant-all`) which would have all possible dependencies (the idea being that I would also be built by hydra) - a little like the docker/distro image that `home-assistant.io` distributes ?
