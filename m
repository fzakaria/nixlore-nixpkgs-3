From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HOTFIX: Do not allow GRUB re-installs at the moment!
Date: Wed, 08 Jul 2015 17:28:17 +0000
Message-ID: <8710.c119670869@nixpkgs.nixlore.dev>
In-Reply-To: <8710@nixpkgs.nixlore.dev>
References: <8710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8710#issuecomment-119670869
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the configuration of GRUB is split over two directories:
/boot/grub/grub.cfg
/boot/boot/grub/...
