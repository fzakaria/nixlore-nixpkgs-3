From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dina-font: fix the installPhase
Date: Tue, 09 Dec 2014 06:55:23 +0000
Message-ID: <5268.c66242229@nixpkgs.nixlore.dev>
In-Reply-To: <5268@nixpkgs.nixlore.dev>
References: <5268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5268#issuecomment-66242229
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean `environment.systemPackages` in `configuration.nix`? You can build from any nixpkgs tree with `sudo nixos-rebuild switch -I nixpkgs=path/to/nixpkgs`.
