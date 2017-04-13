From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stencyl Nix package?
Date: Thu, 13 Apr 2017 12:57:02 +0000
Message-ID: <24487.c293887604@nixpkgs.nixlore.dev>
In-Reply-To: <24487@nixpkgs.nixlore.dev>
References: <24487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24487#issuecomment-293887604
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add this as a pull request? Then it is easier to comment or edit. You either need to extend `LD_LIBRARY_PATH` or expand rpath with patchelf to include `share/stencyl/plaf/neko-linux`.
