From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gx
Date: Fri, 17 Jun 2016 01:21:05 +0000
Message-ID: <16271.c226657864@nixpkgs.nixlore.dev>
In-Reply-To: <16271@nixpkgs.nixlore.dev>
References: <16271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16271#issuecomment-226657864
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think a fetchipfs is strictly necessary. From gx's requirements "Users are encouraged to have a running IPFS daemon of at least version 0.4.0 on their machines. **If not present, gx will use the public gateway**. If you wish to publish a package, a local running daemon is a hard requirement." So I think we just need some sort of integration of nix with gx.
