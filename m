From: "donbright" <donbright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Wed, 16 Aug 2017 06:17:33 +0000
Message-ID: <9415.c322676681@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-322676681
X-GitHub-Login: donbright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the whole '/run' thing invalidates the idea that "to uninstall nix, just rm -rf /nix"

and i really just need a software GL driver working... im running on VMs. seems like this should be do-able without interacting at all with system libraries. I tried export LIBGL_ALWAYS_SOFTWARE=1 and it didn't fix anything
