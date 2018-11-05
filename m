From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: fix most of customization options
Date: Mon, 05 Nov 2018 23:56:53 +0000
Message-ID: <49803.c436080838@nixpkgs.nixlore.dev>
In-Reply-To: <49803@nixpkgs.nixlore.dev>
References: <49803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49803#issuecomment-436080838
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curious, that this kind of error wouldn't trigger a syntax or build error.

in any case, with this patch, both a minimally built vanilla `dwarf-fortress` and a `dfhack` with all addons build and start into their respective main menus.
