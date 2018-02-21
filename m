From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mplayer no pulseaudio support available
Date: Wed, 21 Feb 2018 15:18:47 +0000
Message-ID: <35258.c367360046@nixpkgs.nixlore.dev>
In-Reply-To: <35258@nixpkgs.nixlore.dev>
References: <35258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35258#issuecomment-367360046
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looking at the package definition

Bah, I hate it when the package definition is split between all-packages.nix and the actual expression. In this case it should indeed work with just `nixpkgs.config.pulseaudio = true;`, which is also why it did not cause any recompilation.
