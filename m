From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Wed, 18 Apr 2018 14:57:19 +0000
Message-ID: <39076.c382416735@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-382416735
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can factor out and extend the metadata stuff from `nixos/modules/virtualisation/amazon-image.nix` and `nixos/modules/virtualisation/amazon-init.nix` into a separate module.

BTW I do have to wonder about the security implications of fetching stuff from 169.254.169.254 in arbitrary environments.
