From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of grub timeout
Date: Wed, 25 Sep 2019 16:50:17 +0000
Message-ID: <2776.c535112328@nixpkgs.nixlore.dev>
In-Reply-To: <2776@nixpkgs.nixlore.dev>
References: <2776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2776#issuecomment-535112328
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin "Some reason" is that UEFI does not report modifier key state. See [this bug ticket](https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/425979) and [a recent comment](https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/425979/comments/37).

A patch should therefore try to take into account if the system boots with UEFI.
