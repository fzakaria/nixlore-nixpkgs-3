From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Change the way we check btrfs filesystems
Date: Sun, 03 Aug 2014 08:02:13 +0000
Message-ID: <2566.c50984624@nixpkgs.nixlore.dev>
In-Reply-To: <2566@nixpkgs.nixlore.dev>
References: <2566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2566#issuecomment-50984624
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it also seems that running a read-only check separately is pointless. I suspect the same (or more) is done internally at mount-time again.
