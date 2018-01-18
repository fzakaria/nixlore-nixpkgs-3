From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.383 -> 1.1.414
Date: Thu, 18 Jan 2018 11:17:10 +0000
Message-ID: <33901.c358616917@nixpkgs.nixlore.dev>
In-Reply-To: <33901@nixpkgs.nixlore.dev>
References: <33901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33901#issuecomment-358616917
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara yes, you need to use `nix-env`, `home-manager` or `environment.systemPackages` in nixos.
I think there is a reason, we can not just set `QT_QPA_PLATFORM_PLUGIN_PATH ` as it would prevent other plugins from being loaded.
