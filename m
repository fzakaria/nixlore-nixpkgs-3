From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linux kernel: enable CONFIG_CHECKPOINT_RESTORE
Date: Mon, 08 Sep 2014 17:31:22 +0000
Message-ID: <3545.c54856165@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-54856165
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I once checked it manually by copying the `.config` nixpkgs uses during the kernel-build. Then I enabled `CONFIG_EXPERT` (in menuconfig), saved the result and diffed it. 

But I'm pretty sure there must be a better way by grepping the Kconfig files.
