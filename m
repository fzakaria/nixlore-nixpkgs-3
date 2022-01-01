From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roccat Ryos Keyboard not Working During Early Boot
Date: Sat, 01 Jan 2022 02:57:57 +0000
Message-ID: <24557.c1003490865@nixpkgs.nixlore.dev>
In-Reply-To: <24557@nixpkgs.nixlore.dev>
References: <24557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24557#issuecomment-1003490865
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will be fixed by the replacement im writing for nixos-generate-config.

it uses udev to get the driver for the keyboard

https://github.com/nix-community/nixos-gen-config
