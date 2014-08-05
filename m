From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Change the way we check btrfs filesystems
Date: Tue, 05 Aug 2014 18:59:50 +0000
Message-ID: <2566.c51243415@nixpkgs.nixlore.dev>
In-Reply-To: <2566@nixpkgs.nixlore.dev>
References: <2566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2566#issuecomment-51243415
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's also how I assumed they operated. I've changed the patch to just skip zfs and btrfs when doing filesystem checks as they should both self-heal or fail to mount.
