From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB install failure on recent master
Date: Thu, 26 Jan 2017 23:05:25 +0000
Message-ID: <21830.c275542348@nixpkgs.nixlore.dev>
In-Reply-To: <21830@nixpkgs.nixlore.dev>
References: <21830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21830#issuecomment-275542348
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/1wgbs2w2qq4zr7rl57lll605lj35wshm-grub-2.x-2015-11-16/sbin/grub-install: error: attempt to install to encrypted disk without cryptodisk enabled. Set `GRUB_ENABLE_CRYPTODISK=y' in file `/nix/store/1wgbs2w2qq4zr7rl57lll605lj35wshm-grub-2.x-2015-11-16/etc/default/grub'.`

That seemed to say that, no idea what the issue was then, so I'm closing this, please reopen if it occurs again.
