From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Example in nixos-container docs is broken
Date: Mon, 20 Apr 2015 17:40:34 +0000
Message-ID: <7421.c94519748@nixpkgs.nixlore.dev>
In-Reply-To: <7421@nixpkgs.nixlore.dev>
References: <7421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7421#issuecomment-94519748
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably better to add `networking.firewall.allowedTCPPorts = [ 80 ];`
