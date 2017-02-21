From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Tue, 21 Feb 2017 23:29:34 +0000
Message-ID: <19663.c281516828@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-281516828
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a setcap wrapper as described in the [README.md](https://github.com/SirCmpwn/sway#compiling-from-source) using our new [setcap wrapper module](https://github.com/NixOS/nixpkgs/pull/16654)?
