From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d -> No space left on device
Date: Sat, 23 Jan 2016 09:06:17 +0000
Message-ID: <12559.c174164350@nixpkgs.nixlore.dev>
In-Reply-To: <12559@nixpkgs.nixlore.dev>
References: <12559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12559#issuecomment-174164350
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On some filesystems even deleting often requires allocating additional space (COW). I've had such a story with btrfs.
