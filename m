From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.secrets` is undocumented and appears broken
Date: Thu, 16 Apr 2020 18:29:23 +0000
Message-ID: <41608.c614822505@nixpkgs.nixlore.dev>
In-Reply-To: <41608@nixpkgs.nixlore.dev>
References: <41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41608#issuecomment-614822505
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also would like it if this could be un-reverted, because without some secrets options for grub which are executed at Activation time, I cannot build my initrd ssh. This is due the pure mode of flakes, where I would have to provide my ssh host keys as an flake, or load them after build time.
