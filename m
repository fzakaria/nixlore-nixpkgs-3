From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Wed, 08 Apr 2020 13:55:24 +0000
Message-ID: <84522.r389998123@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#pullrequestreview-389998123
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Looks solid. I also want to get the opinion of @joachifm 

In future it would be great to also integrate this kernel into `nixpkgs/pkgs/os-specific/linux/kernel/update.sh` Otherwise we the hardened kernel might get out-of-date.

Reviewed-by: Mic92 <Mic92@users.noreply.github.com>
