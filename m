From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package collisions
Date: Tue, 18 Apr 2017 08:55:56 +0000
Message-ID: <9080.c294735972@nixpkgs.nixlore.dev>
In-Reply-To: <9080@nixpkgs.nixlore.dev>
References: <9080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9080#issuecomment-294735972
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases they are different implementation of the same program (e.g. busybox symlinks).

It's true that the collisions that happen in default system packages should better get resolved on nixos/nixpkgs level and afterwards we can (again) make those same-priority collisions fatal, like it's in `nix-env`.
