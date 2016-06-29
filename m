From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot find nix.useSandbox
Date: Wed, 29 Jun 2016 16:21:33 +0000
Message-ID: <15112.c229409457@nixpkgs.nixlore.dev>
In-Reply-To: <15112@nixpkgs.nixlore.dev>
References: <15112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15112#issuecomment-229409457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm: I believe the problem is the other way around &ndash; the default nix on 16.03 still uses only the old _chroot_\* naming.
