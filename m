From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: CVE-2019-13232
Date: Thu, 25 Jul 2019 20:38:27 +0000
Message-ID: <64909.c515205392@nixpkgs.nixlore.dev>
In-Reply-To: <64909@nixpkgs.nixlore.dev>
References: <64909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64909#issuecomment-515205392
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke unpacking of some(all?) lua rocks.
`luaPackages.luasocket` for example.
