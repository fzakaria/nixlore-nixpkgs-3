From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/taskserver: Firewall is opened on all interfaces
Date: Mon, 13 Jun 2022 16:09:50 +0000
Message-ID: <68839.c1154111680@nixpkgs.nixlore.dev>
In-Reply-To: <68839@nixpkgs.nixlore.dev>
References: <68839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68839#issuecomment-1154111680
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be [fixed on 22.05](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/services/misc/taskserver/default.nix#L567=) after all.
