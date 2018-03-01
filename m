From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: many qt apps crash on launch??
Date: Thu, 01 Mar 2018 16:26:44 +0000
Message-ID: <36173.c369647580@nixpkgs.nixlore.dev>
In-Reply-To: <36173@nixpkgs.nixlore.dev>
References: <36173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36173#issuecomment-369647580
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think this is expected, there was some effort to fix this https://github.com/NixOS/nixpkgs/issues/15498 https://github.com/NixOS/nixpkgs/issues/17448 but as I understand it, it is very hard, or even impossible when you have installed QT applications using both `configuration.nix` and `nix-env`.
