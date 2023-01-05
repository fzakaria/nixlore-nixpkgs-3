From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd secrets should be per-generation
Date: Thu, 05 Jan 2023 20:45:59 +0000
Message-ID: <85563.c1372725656@nixpkgs.nixlore.dev>
In-Reply-To: <85563@nixpkgs.nixlore.dev>
References: <85563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85563#issuecomment-1372725656
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. If someone wanted to fix systemd too it looks like an analogous fix could be had fairly easily by modifying this in a similar way:

https://github.com/NixOS/nixpkgs/blob/af0b453724a59bc8fa90fa1dfad30896cc3df529/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L109-L116
