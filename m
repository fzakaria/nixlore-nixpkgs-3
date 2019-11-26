From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us broken on 19.09
Date: Tue, 26 Nov 2019 19:58:05 +0000
Message-ID: <74273.c558793527@nixpkgs.nixlore.dev>
In-Reply-To: <74273@nixpkgs.nixlore.dev>
References: <74273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74273#issuecomment-558793527
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think we can probably use `libsForQt5.callPackage` instead of `libsForQt59.callPackage`. Though this shouldn't be happening in general...

Hopefully backportable fixes on master.
