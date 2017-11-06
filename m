From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Mon, 06 Nov 2017 22:18:31 +0000
Message-ID: <16727.c342306840@nixpkgs.nixlore.dev>
In-Reply-To: <16727@nixpkgs.nixlore.dev>
References: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727#issuecomment-342306840
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged OpenJFX privately one time because I wanted to try Cryptomator, which depends on it.

https://github.com/eqyiel/nixos-config/blob/7f061191e906102588ff4d537f0b33e0c30d45eb/pkgs/openjfx/default.nix

I gave up on Cryptomator so I don't have any motivation to work on this, but you would be welcome to use it as a starting point.

You can tell OpenJDK how to find it like this: https://github.com/eqyiel/nixos-config/blob/7f061191e906102588ff4d537f0b33e0c30d45eb/pkgs/cryptomator/default.nix#L26-L55
