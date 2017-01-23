From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namecoind: refactor nixos module
Date: Mon, 23 Jan 2017 08:29:40 +0000
Message-ID: <22044.c274426569@nixpkgs.nixlore.dev>
In-Reply-To: <22044@nixpkgs.nixlore.dev>
References: <22044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22044#issuecomment-274426569
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the travis build fails with what seems a valid error : `The option `services.dnschain.namecoin' defined in `/home/travis/build/NixOS/nixpkgs/nixos/modules/services/networking/namecoind.nix' does not exist.`
Can you reproduce this locally ?
