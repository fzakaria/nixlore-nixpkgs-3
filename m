From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has gid-uid collisions in modules/misc/ids.nix
Date: Sat, 23 Aug 2014 10:54:20 +0000
Message-ID: <3727.c53149643@nixpkgs.nixlore.dev>
In-Reply-To: <3727@nixpkgs.nixlore.dev>
References: <3727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3727#issuecomment-53149643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have "collisions" (same ID and different name) even on IDs 1, 2, 3, ...

What's the risk of these? If it's a problem, why don't we have a single list of IDs, used for both groups and users?
