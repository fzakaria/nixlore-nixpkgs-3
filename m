From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: add flatpak's XDG_DATA_DIRS to the environment
Date: Mon, 21 May 2018 22:29:56 +0000
Message-ID: <40881.c390802374@nixpkgs.nixlore.dev>
In-Reply-To: <40881@nixpkgs.nixlore.dev>
References: <40881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40881#issuecomment-390802374
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you refactor it to use ```environment.profiles``` instead?

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix#L26
