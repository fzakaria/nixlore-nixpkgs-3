From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-selinux-policy: init at 1.0
Date: Fri, 08 Feb 2019 16:54:59 +0000
Message-ID: <46612.rc255153649@nixpkgs.nixlore.dev>
In-Reply-To: <46612.patch.ab945d54ed0d@nixpkgs.nixlore.dev>
References: <46612@nixpkgs.nixlore.dev> <46612.patch.ab945d54ed0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46612#discussion_r255153649
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nix-selinux-policy/LICENSE b/pkgs/os-specific/linux/nix-selinux-policy/LICENSE
> @@ -0,0 +1,674 @@
> +                    GNU GENERAL PUBLIC LICENSE

IMHO individual Nix expressions in Nixpkgs should not have different licenses.
