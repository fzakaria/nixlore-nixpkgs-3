From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Wed, 26 Aug 2020 18:49:03 +0000
Message-ID: <79370.c681058819@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-681058819
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kwohlfahrt:

> device-tree parameters are a feature of the raspberry pi bootloader, and don't work with the standard device-tree toolchain (including dtc). I usually just copy the source for the overlay and manually insert the parameter.

@sorki:

> basically this part [..] which could be templated using Nix if you provide the overlay as Nix string.

I don't know a thing about decompiling dt overlays and manually inserting such parameters. Do you think it'd be possible to add another option to the `overlays` submodule that will do what you described? You have contributed a lot already so I hope this is not too much to ask.
