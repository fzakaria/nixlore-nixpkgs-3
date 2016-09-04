From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't deploy 16.09 on top of 16.03 using NixOps + libvirtd: permission denied
Date: Sun, 04 Sep 2016 17:08:33 +0000
Message-ID: <18294.c244615067@nixpkgs.nixlore.dev>
In-Reply-To: <18294@nixpkgs.nixlore.dev>
References: <18294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18294#issuecomment-244615067
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, for some reason public ssh key from my user is inside `/etc/ssh/authorized_keys.d/root`.

`NIXOPS_LIBVIRTD_PUBKEY` is not set.
