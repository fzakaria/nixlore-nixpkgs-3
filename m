From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add solid-server to the list of node packages
Date: Fri, 21 Jul 2017 12:45:09 +0000
Message-ID: <27530.c316991281@nixpkgs.nixlore.dev>
In-Reply-To: <27530@nixpkgs.nixlore.dev>
References: <27530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27530#issuecomment-316991281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add at least `node-packages-v6.nix`. Otherwise the package will be not available for install. You can later add a module to `nixos/` to care of the configuration/systemd service part.
