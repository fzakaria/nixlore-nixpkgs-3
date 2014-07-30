From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Change the way we check btrfs filesystems
Date: Wed, 30 Jul 2014 15:01:30 +0000
Message-ID: <2566.c50626868@nixpkgs.nixlore.dev>
In-Reply-To: <2566@nixpkgs.nixlore.dev>
References: <2566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2566#issuecomment-50626868
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we actually run `btrfs check` at all? The `fsck.btrfs` program suggests that it shouldn't be run automatically.
