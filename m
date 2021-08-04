From: "SnVIZQ" <SnVIZQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Wed, 04 Aug 2021 20:57:30 +0000
Message-ID: <46541.c892968898@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-892968898
X-GitHub-Login: SnVIZQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have applied your patch (addition of cache_check stuff to lvm.nix) on top of b1ee3bc424b commit (release-21.05 branch from 2021-08-04_10-54-24), removed the "old hack" (extension of extraUtilsCommands{,Test} from my older post above), set the services.lvm.boot.thin.enable to true, rebuilt and activated this configuration and I can confirm it booted just fine.

So I'd vote for having the patch applied because it solves my issue. :-)
