From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crashplan: 4.8.2 -> 4.8.3
Date: Sat, 24 Jun 2017 18:33:40 +0000
Message-ID: <26807.c310857211@nixpkgs.nixlore.dev>
In-Reply-To: <26807@nixpkgs.nixlore.dev>
References: <26807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26807#issuecomment-310857211
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`CrashPlanDesktop` is just a front-end for https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/crashplan.nix, so you have to set `services.crashplan.enable = true` in `configuration.nix` before it'll do anything useful.  (The service creates and populates `/var/lib/crashplan`.)
