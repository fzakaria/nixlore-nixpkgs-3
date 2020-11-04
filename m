From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS ARM A1 instances
Date: Wed, 04 Nov 2020 07:23:38 +0000
Message-ID: <52779.c721559374@nixpkgs.nixlore.dev>
In-Reply-To: <52779@nixpkgs.nixlore.dev>
References: <52779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52779#issuecomment-721559374
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for the pointer! I should've just grepped for those commands. 🙂

But looks like a dead end for me. The script is fine, it just needs to be run against the aarch64 build output, looks like. But I can't find any reference to the script in the NixOS org here on GitHub, so no clue how it is connected.

Looking at the way `nixos/modules/virtualisation/ec2-amis.nix` is updated, I'm thinking this is possibly a manual process?
