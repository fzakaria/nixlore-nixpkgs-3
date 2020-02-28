From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HomeAssistant fails to start if using dependencies
Date: Fri, 28 Feb 2020 09:17:27 +0000
Message-ID: <81222.c592423463@nixpkgs.nixlore.dev>
In-Reply-To: <81222@nixpkgs.nixlore.dev>
References: <81222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81222#issuecomment-592423463
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're not really doing anything wrong — just using a component that nobody has used with nixos before and thus isn't supported (yet :wink:). The dependencies for components need to be specified manually in `pkgs/servers/home-assistant/component-packages.nix` — a PR to do this for mitemp_bt and met would be welcome!
