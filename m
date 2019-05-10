From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssdp: 1.2.0 -> 1.2.1
Date: Fri, 10 May 2019 11:51:59 +0000
Message-ID: <60976.c491261918@nixpkgs.nixlore.dev>
In-Reply-To: <60976@nixpkgs.nixlore.dev>
References: <60976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60976#issuecomment-491261918
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.gnome.org/GNOME/gssdp/blob/gssdp-1.2.1/NEWS

> - Fix portability issues with gssdp_net_get_device_list
> - Fix a local vs. global include in public header
> - Fixed: gssdp 1.2.0 does not compile on macOS (use of undeclared identifier 'AF_PACKET')
