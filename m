From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added old stable nodejs v0.10.38
Date: Thu, 16 Apr 2015 07:44:16 +0000
Message-ID: <7145.c93668266@nixpkgs.nixlore.dev>
In-Reply-To: <7145@nixpkgs.nixlore.dev>
References: <7145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7145#issuecomment-93668266
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you can simply override nodePackages with new nodejs, you shall not import node-packages.nix
