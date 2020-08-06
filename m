From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-import services do not wait for LUKS devices to be opened (need a cryptsetup.target)
Date: Thu, 06 Aug 2020 11:28:57 +0000
Message-ID: <31258.c669871963@nixpkgs.nixlore.dev>
In-Reply-To: <31258@nixpkgs.nixlore.dev>
References: <31258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31258#issuecomment-669871963
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of https://github.com/NixOS/nixpkgs/issues/75540, which should be fixed by https://github.com/NixOS/nixpkgs/pull/66856 - closing.

@benley feel free to open another issue if you're still experiencing problems after this has trickled into nixos-unstable.
