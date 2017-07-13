From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support initrd secrets in GRUB
Date: Thu, 13 Jul 2017 21:18:06 +0000
Message-ID: <26175.c315205066@nixpkgs.nixlore.dev>
In-Reply-To: <26175@nixpkgs.nixlore.dev>
References: <26175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26175#issuecomment-315205066
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can puts secrets in an additionnal initrd readable by root only, and use `boot.loader.grub.extraInitrd`
See https://github.com/NixOS/nixpkgs/pull/22969
