From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub should check if kernel/initrd/init exist while generating the grub.cfg
Date: Thu, 01 Sep 2016 08:10:41 +0000
Message-ID: <17531.c244007335@nixpkgs.nixlore.dev>
In-Reply-To: <17531@nixpkgs.nixlore.dev>
References: <17531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17531#issuecomment-244007335
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, should `grub-install` really inspect current state of mounts to determine the booting logic? That really sounds error prone as configuration may be different than the state.
