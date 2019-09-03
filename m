From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus/pcmanfm without DE can't use GVFS
Date: Tue, 03 Sep 2019 18:23:49 +0000
Message-ID: <29137.c527579650@nixpkgs.nixlore.dev>
In-Reply-To: <29137@nixpkgs.nixlore.dev>
References: <29137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29137#issuecomment-527579650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.gvfs.enable = true` sets the `GIO_EXTRA_MODULES` variable since 4bb6625767b2428cbacb712165f5db63ebadcf66.
