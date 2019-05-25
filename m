From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi blanks display after a few minutes idle
Date: Sat, 25 May 2019 17:08:46 +0000
Message-ID: <61719.c495933800@nixpkgs.nixlore.dev>
In-Reply-To: <61719@nixpkgs.nixlore.dev>
References: <61719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61719#issuecomment-495933800
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiderbit If you find value in the above behaviour you could create a PR modifying https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/kodi.nix to add your snippet above.

As far as the controller goes... I assume you don't know if this was an issue with 17.09 because you didn't have the screen off issue?

Might we consider this issue resolved?
