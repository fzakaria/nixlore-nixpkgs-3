From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlb: 0.1.7 -> 0.1.8
Date: Thu, 28 Mar 2019 22:11:03 +0000
Message-ID: <58373.c477789997@nixpkgs.nixlore.dev>
In-Reply-To: <58373@nixpkgs.nixlore.dev>
References: <58373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58373#issuecomment-477789997
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add [installed tests](https://github.com/NixOS/nixpkgs/issues/34987)?

I can do this, but looking at https://github.com/hughsie/libxmlb/commit/365f598e413abe4f39503d879e4e0953ddc9bc5b I'd need another [patch](https://github.com/NixOS/nixpkgs/blob/c94f6f22d89668bb0c64db0e77d26f69e27eb395/pkgs/tools/misc/colord/installed-tests-path.patch).
Should I opt for pr'ing an option upstream?
