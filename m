From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: update to 0.12.3 and build with qt5
Date: Wed, 24 Jun 2015 11:04:09 +0000
Message-ID: <8481.c114829153@nixpkgs.nixlore.dev>
In-Reply-To: <8481@nixpkgs.nixlore.dev>
References: <8481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8481#issuecomment-114829153
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The propagation is only strictly needed if the package has a runtime dependency on `qt5.tools`, but I don't know of any way to encode that logic in Nix.
