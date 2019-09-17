From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdl2-config: command not found
Date: Tue, 17 Sep 2019 23:08:06 +0000
Message-ID: <58177.c532435740@nixpkgs.nixlore.dev>
In-Reply-To: <58177@nixpkgs.nixlore.dev>
References: <58177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58177#issuecomment-532435740
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm at loss here. `nix-index` shows that there is `nixos.SDL2.dev` attribute and even a name with a hash. I can see that directory in my /nix/store. But `nix-env -iA nixos.SDL2.dev` ignores `dev` suffix and installs `nixos.SDL2` instead. How can I install `SDL2.dev`?
