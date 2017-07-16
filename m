From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Sun, 16 Jul 2017 22:17:20 +0000
Message-ID: <27065.c315641394@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-315641394
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elitak: I see. I can definitely see there are good reasons that it works the way it does. However I'm currently trying to get the `nix-channel --update` or the NixOS `autoUpgrade` feature but for overlays managed via a git repository. Do you know if there's any way to get this behavior? I somehow really dislike the current ways of doing it: `cd ~/.config/nixpkgs/overlays/my-overlays; git pull`.
