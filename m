From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom-1.22.0: `apm publish` doesn't work
Date: Sat, 09 Dec 2017 16:37:12 +0000
Message-ID: <32297.c350486916@nixpkgs.nixlore.dev>
In-Reply-To: <32297@nixpkgs.nixlore.dev>
References: <32297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32297#issuecomment-350486916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe adding `libsecret` here can help: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/atom/env.nix#L7
