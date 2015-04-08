From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: point to latests longterm kernel 3.18
Date: Wed, 08 Apr 2015 02:54:54 +0000
Message-ID: <6858.c90789021@nixpkgs.nixlore.dev>
In-Reply-To: <6858@nixpkgs.nixlore.dev>
References: <6858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6858#issuecomment-90789021
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat unfortunately the bug is a real problem: "Current stable kernels (< 3.19.4) may fail to mount btrfs and deadlock on boot" -> https://btrfs.wiki.kernel.org/index.php/Gotchas
