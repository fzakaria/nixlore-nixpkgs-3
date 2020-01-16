From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 16 Jan 2020 08:34:28 +0000
Message-ID: <70910.c575042382@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-575042382
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it is worth it. The pinning experience is not *that* horrible (especially if you use a `shell.nix` in your project), and might create incentives in the right direction. For what it's worth:

- ArchLinux already [updated](https://www.archlinux.org/packages/community/x86_64/python-tensorflow/) (and they don't even have the pinning option)
- optuna seems to [support](https://www.archlinux.org/packages/community/x86_64/python-tensorflow/) tf2, although some examples are [failing](https://www.archlinux.org/packages/community/x86_64/python-tensorflow/).

Is anyone aware of packages in nixpkgs that actually still have a hard dependency on tf1?
