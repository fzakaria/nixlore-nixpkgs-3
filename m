From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: deny networkmanager from managing the ve-* and vb-* NICs
Date: Tue, 21 Nov 2017 10:35:28 +0000
Message-ID: <31888.c345985621@nixpkgs.nixlore.dev>
In-Reply-To: <31888@nixpkgs.nixlore.dev>
References: <31888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31888#issuecomment-345985621
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't this better suited for `/etc/udev/rules.d/85-nm-unmanaged.rules`? You can mark devices as `NM_UNMANAGED`  using `udev` rules.
