From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uhub: initial package and service expression
Date: Wed, 06 Aug 2014 12:22:57 +0000
Message-ID: <2870.c51327102@nixpkgs.nixlore.dev>
In-Reply-To: <2870@nixpkgs.nixlore.dev>
References: <2870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2870#issuecomment-51327102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split the plugins into outputs and then refence them in the NixOS module. https://github.com/ehmry/nixpkgs/blob/uhub/nixos/modules/services/misc/uhub.nix
