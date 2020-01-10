From: "a13xp0p0v" <a13xp0p0v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: Hardened kernel flags
Date: Fri, 10 Jan 2020 15:11:38 +0000
Message-ID: <76850.c573073747@nixpkgs.nixlore.dev>
In-Reply-To: <76850@nixpkgs.nixlore.dev>
References: <76850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76850#issuecomment-573073747
X-GitHub-Login: a13xp0p0v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

The [kconfig-hardened-check](https://github.com/a13xp0p0v/kconfig-hardened-check) tool provides some hardening recommendations for your kernel config.

You can learn the relationships between these hardening options and vulnerability classes / exploitation techniques using the [Linux Kernel Defence Map](https://github.com/a13xp0p0v/linux-kernel-defence-map). Your questions and feedback is welcome.

I've also examined your [nixpkgs script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/hardened-config.nix) and took some ideas from it:
https://github.com/a13xp0p0v/kconfig-hardened-check/commit/5c67369249f22690efe4c96c54ef6b0bd0496c13

Thanks!
