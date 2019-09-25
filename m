From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Wed, 25 Sep 2019 01:54:05 +0000
Message-ID: <68147.c534816511@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-534816511
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh Oh, that change hasn't hit master yet https://github.com/NixOS/nixpkgs/commit/1ff3a0c4986befbda79b108103496fa4f846fd9a.

And it does seem it has this function. I don't think the module for iwd handles any config file so I bet our issue is right there.
