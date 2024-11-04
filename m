From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JDK issues
Date: Mon, 04 Nov 2024 00:46:00 +0000
Message-ID: <75055.c2453656602@nixpkgs.nixlore.dev>
In-Reply-To: <75055@nixpkgs.nixlore.dev>
References: <75055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75055#issuecomment-2453656602
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will leave it opened waiting for someone with a higher knowledge than mine to determinate if it's an issue imputable to jdk nixos pkgs itself or not.

This is not our bug; these packages should be added in the individual Nix packages instead of the JDK/JRE packages.

Additionally, all links provided in the original comment are 404s.

To add on, I'm assuming that this isn't an issue because https://github.com/nix-community/robotnix exists and appears to be thriving.
