From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8723bs: 2016-04-11 -> 2017-04-06
Date: Tue, 19 Sep 2017 20:15:28 +0000
Message-ID: <28654.c330660288@nixpkgs.nixlore.dev>
In-Reply-To: <28654@nixpkgs.nixlore.dev>
References: <28654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28654#issuecomment-330660288
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads-up, due to this PR, generated `hardware-configuration.nix` files break, because they contain `imports = [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix> ];`
