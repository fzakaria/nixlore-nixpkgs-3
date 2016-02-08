From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standard gentoo-like "use" flags across nixpkgs
Date: Mon, 08 Feb 2016 17:57:37 +0000
Message-ID: <12877.c181498137@nixpkgs.nixlore.dev>
In-Reply-To: <12877@nixpkgs.nixlore.dev>
References: <12877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12877#issuecomment-181498137
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to keep the space of flags fairly small so that we can conceivably get Hydra to build common combinations of them. Some sort of audio enable/disable flag also sounds reasonable, but I might just lump it under `headless` to keep the combination set small.
