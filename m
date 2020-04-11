From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.secrets` is undocumented and appears broken
Date: Sat, 11 Apr 2020 14:56:53 +0000
Message-ID: <41608.c612439718@nixpkgs.nixlore.dev>
In-Reply-To: <41608@nixpkgs.nixlore.dev>
References: <41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41608#issuecomment-612439718
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any progress on un-reverting this? systemd-boot has supported initrd secrets for a while now and other NixOS modules use them; I was surprised that GRUB doesn't in #84976.

cc @joachifm
