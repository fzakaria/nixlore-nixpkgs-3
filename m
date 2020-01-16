From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 16 Jan 2020 09:36:08 +0000
Message-ID: <70910.c575065459@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-575065459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if it is worth it. The pinning experience is not _that_ horrible (especially if you use a `shell.nix` in your project), and might create incentives in the right direction. For what it's worth:
> 
>     * ArchLinux already [updated](https://www.archlinux.org/packages/community/x86_64/python-tensorflow/) (and they don't even have the pinning option)
> 
>     * optuna seems to [support](https://www.archlinux.org/packages/community/x86_64/python-tensorflow/) tf2, although some examples are [failing](https://www.archlinux.org/packages/community/x86_64/python-tensorflow/).
> 
> 
> Is anyone aware of packages in nixpkgs that actually still have a hard dependency on tf1?

there's a few python packages: `graph_nets, imbalanced_learn, tflearn` and a few others. Looking at arch, it looks like they dont have any packages that directly rely on tensorflow besides the packages bundled with like tensorboard
