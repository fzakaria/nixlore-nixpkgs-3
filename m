From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xe-guest-utilities: init at 6.2.0
Date: Wed, 30 Mar 2016 05:22:26 +0000
Message-ID: <14305.c203253148@nixpkgs.nixlore.dev>
In-Reply-To: <14305@nixpkgs.nixlore.dev>
References: <14305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14305#issuecomment-203253148
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not add the services to the nixos/modules/virtualisation/xen-domU.nix and did not add the module to the module-list.nix

I think it's ok to add this module to `module-list.nix` because otherwise this service module can't be used easily. It isn't enabled by default so this shouldn't really matter.

Thanks! The code looks ok to me. If you add this module to `module-list.nix` and squash your commits, I think we can merge this and maybe later enable this by default for Xen domUs. :+1:
