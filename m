From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Mon, 11 Jan 2016 10:28:55 +0000
Message-ID: <11865.c170501552@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-170501552
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate, it seems to not work with fuse and journaled FS: http://www.mygnu.de/index.php/2012/02/qemu-kvm-with-cachenone-fails-on-ext4-filesystem-with-journal_data-option/

I'll revert.
