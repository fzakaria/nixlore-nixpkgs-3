From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: fix "bash: Argument list too long" error
Date: Mon, 17 Feb 2020 10:52:45 +0000
Message-ID: <80348.c586934173@nixpkgs.nixlore.dev>
In-Reply-To: <80348@nixpkgs.nixlore.dev>
References: <80348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80348#issuecomment-586934173
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS `boot` test is [using](https://github.com/NixOS/nixpkgs/blob/fc592a52cacfbf5f22e6479a22263983f5346ea6/nixos/tests/boot.nix#L55) `symlinkJoin` so let's test it:

@GrahamcOfBorg test boot
