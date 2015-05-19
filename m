From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages derivations not listed with nix-env --query
Date: Tue, 19 May 2015 10:24:38 +0000
Message-ID: <7888.c103429484@nixpkgs.nixlore.dev>
In-Reply-To: <7888@nixpkgs.nixlore.dev>
References: <7888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7888#issuecomment-103429484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC this was intentionally disabled due to nodePackages evaluation being expensive.
