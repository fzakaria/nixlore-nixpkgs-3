From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlp: force necessary settings
Date: Sat, 29 Feb 2020 13:38:06 +0000
Message-ID: <81346.c592946535@nixpkgs.nixlore.dev>
In-Reply-To: <81346@nixpkgs.nixlore.dev>
References: <81346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81346#issuecomment-592946535
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in this case it is better to
* not use mkForce 
* use real assertions, with links to the part of the tlp documentation which explains why this setting is mandatory.
