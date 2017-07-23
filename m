From: "DCPRevere" <DCPRevere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install google-chrome (404).
Date: Sun, 23 Jul 2017 21:23:58 +0000
Message-ID: <25880.c317283271@nixpkgs.nixlore.dev>
In-Reply-To: <25880@nixpkgs.nixlore.dev>
References: <25880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25880#issuecomment-317283271
X-GitHub-Login: DCPRevere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AshtonKem can you try running `sudo nix-channel --update` and then `sudo nixos-rebuild switch`? This worked for me.
