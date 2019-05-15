From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: unstable-2019-03-07 -> unstable-2019-05-03
Date: Wed, 15 May 2019 06:38:29 +0000
Message-ID: <61477.c492524305@nixpkgs.nixlore.dev>
In-Reply-To: <61477@nixpkgs.nixlore.dev>
References: <61477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61477#issuecomment-492524305
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you need to have some kernel modules loaded. This is just the graphical frontend.
On master [there is a module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/anbox.nix) taking care of the system config.
