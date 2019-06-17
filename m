From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Mon, 17 Jun 2019 09:27:47 +0000
Message-ID: <63201.c502607160@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201#issuecomment-502607160
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative would be moving the default value from `options` to `config` section so it has the same priority (cf. [`environment.systemPath`](https://github.com/NixOS/nixpkgs/blob/092c25ac08ad680b30d201c946aa978e3f23d007/nixos/modules/config/system-path.nix#L109)). But it would be a BC break.
