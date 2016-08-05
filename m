From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Fri, 05 Aug 2016 10:02:16 +0000
Message-ID: <14999.c237812559@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-237812559
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit another instance of this (on btrfs), but I'm sure it wasn't due to `rw` flag. I would really like to catch these errors since it's really annoying to get unbootable server.
