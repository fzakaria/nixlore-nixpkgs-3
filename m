From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 needs boltd for Thunderbolt 3 support
Date: Mon, 18 Feb 2019 05:53:51 +0000
Message-ID: <55938.c464595222@nixpkgs.nixlore.dev>
In-Reply-To: <55938@nixpkgs.nixlore.dev>
References: <55938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55938#issuecomment-464595222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There ought to be a message https://github.com/mesonbuild/meson/blob/da34bea893b3b309800e0f03021a99ee58c599d6/mesonbuild/minstall.py#L353
Perhaps you can find it in build directory  under `build/meson-logs` if you run `nix-build` with `-K`.
