From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hotfixes for nixos-unstable
Date: Sat, 27 Jun 2015 19:51:05 +0000
Message-ID: <8480.c116123042@nixpkgs.nixlore.dev>
In-Reply-To: <8480@nixpkgs.nixlore.dev>
References: <8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8480#issuecomment-116123042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finding the revision isn't difficult, e.g. just read `/nix/var/nix/profiles/per-user/admin/channels-115-link/nixpkgs-unstable/svn-revision`, moreover those `channels-*-link` symlinks are timestamped.

I guess you did notice that with nix-1.9 one can then do stuff like `$ nix-env -iA firefox -f https://github.com/NixOS/nixpkgs-channels/archive/8a3eea054838b55aca962c3fbde9c83c102b8bf2.tar.gz`.
