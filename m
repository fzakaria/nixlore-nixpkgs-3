From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Wed, 08 Aug 2018 18:10:21 +0000
Message-ID: <44307.c411500402@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-411500402
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be due to explicit PIDfile specification
https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/services/monitoring/teamviewer.nix#L37
Maybe it should be removed?

Unfortunately, teamviewer SIGSEVs for me, so can't check if myself.
