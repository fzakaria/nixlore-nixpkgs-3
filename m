From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Wed, 13 Dec 2017 16:12:20 +0000
Message-ID: <32602.c351439173@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351439173
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What i could think of is using `pypi2nix` and just freeze all required applications (with tests disabled) and refreeze on each version change.

Won't help, because we need a coherent set that works for Python 2.7, 3.4, 3.5, 3.6 and preferably also PyPI. With `pypi2nix` you generate for one version.

But I thought that certain openstack libraries were already marked as broken, so I wouldn't imagine you having to upgrade them then.
